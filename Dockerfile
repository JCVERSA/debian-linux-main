# syntax=docker/dockerfile:1
#
# Fast, general-purpose Debian web terminal.
# Optimised for Railway's small instances: no compilers, no docs, no system-info package,
# one apt layer, and a startup guard that fails closed instead of exposing a root shell.
#
# PURPOSE - EDUCATIONAL USE ONLY.
# This image exists for learning and practising Linux: the shell, package management,
# permissions, scripting and networking, inside a disposable environment you control.
# It is not a tool for bypassing access controls, quotas, paywalls, rate limits or
# network restrictions, and it must not be used to break any law or any provider's
# terms of service. A password-protected root shell exposed to the internet is your
# responsibility to secure and to use lawfully.
# Users are expected to comply with all applicable laws and with Railway's terms.

FROM debian:bookworm-slim

# ttyd release. 1.7.3 is deliberate: 1.7.6+ flips the default to readonly and needs an
# explicit --writable, and 1.7.7 has an open credential-auth report upstream.
ARG TTYD_VERSION=1.7.3

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8 \
    TERM=xterm-256color

# Never unpack docs/man/info: unused in a terminal and the cheapest MB to avoid.
RUN printf '%s\n' \
        'path-exclude=/usr/share/doc/*' \
        'path-exclude=/usr/share/man/*' \
        'path-exclude=/usr/share/info/*' \
        > /etc/dpkg/dpkg.cfg.d/01-nodoc

# One layer. No recommends (they pull imagemagick-class extras), no apt-get upgrade
# (pure build time), lists removed afterwards. Deliberately excluded: build-essential and
# python3-dev, which cost roughly 310 MB for compilers a shell rarely needs. Install them
# later with: apt update && apt install -y build-essential
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        bash-completion \
        bind9-dnsutils \
        ca-certificates \
        curl \
        file \
        fzf \
        git \
        htop \
        jq \
        less \
        lsof \
        nano \
        ncdu \
        netcat-openbsd \
        procps \
        psmisc \
        python3 \
        python3-pip \
        python3-venv \
        rsync \
        tmux \
        tree \
        unzip \
        vim-tiny \
        wget \
        xz-utils \
        zip && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Fail the build if the binary cannot run here, instead of shipping a broken image.
RUN wget -O /usr/local/bin/ttyd \
        "https://github.com/tsl0922/ttyd/releases/download/${TTYD_VERSION}/ttyd.x86_64" && \
    chmod 0755 /usr/local/bin/ttyd && \
    /usr/local/bin/ttyd --version

# Startup guard, generated at build time so the repository stays a single file.
# Note on the credential length check below: ttyd 1.7.x base64-encodes the whole
# "user:pass" string into a fixed 256-byte stack buffer (src/server.c, case 'c') and does
# not check the return value, so an over-long credential is silently truncated and the
# server would then never accept the password you typed. 170 bytes of cleartext encodes to
# 228 characters, which still fits; the guard keeps us away from the boundary.
# The heredoc is quoted, so nothing is expanded at build time. It validates the credentials
# and then execs ttyd, which therefore runs as PID 1 and receives SIGTERM directly.
RUN cat > /usr/local/bin/entrypoint.sh <<'ENTRYPOINT'
#!/bin/sh
set -eu

fail() {
    printf 'entrypoint: %s\n' "$1" >&2
    exit 64
}

if [ -z "${USERNAME:-}" ]; then
    fail "USERNAME is required - set it in Railway -> Variables"
fi
if [ -z "${PASSWORD:-}" ]; then
    fail "PASSWORD is required - set it in Railway -> Variables"
fi

# ':' is ttyd's credential separator, so it cannot appear in a username.
case "$USERNAME" in
    *[[:space:]:]*) fail "USERNAME must not contain whitespace or ':'" ;;
    -*) fail "USERNAME must not start with '-'" ;;
esac

# Whitespace would split into extra ttyd arguments; a leading '-' could be read as a flag.
case "$PASSWORD" in
    *[[:space:]]*) fail "PASSWORD must not contain whitespace" ;;
    -*) fail "PASSWORD must not start with '-'" ;;
esac

# ttyd 1.7.x base64-encodes the whole credential into a fixed 256-byte buffer.
if [ "$(( ${#USERNAME} + ${#PASSWORD} ))" -gt 170 ]; then
    fail "USERNAME plus PASSWORD must be at most 170 characters"
fi

PORT="${PORT:-8080}"
case "$PORT" in
    ''|*[!0-9]*) fail "PORT must be numeric, got '$PORT'" ;;
esac

MAX_CLIENTS="${TERMINAL_MAX_CLIENTS:-6}"
case "$MAX_CLIENTS" in
    ''|*[!0-9]*|0) fail "TERMINAL_MAX_CLIENTS must be a positive integer" ;;
esac

CWD="${TERMINAL_CWD:-/root}"
if [ ! -d "$CWD" ]; then
    fail "TERMINAL_CWD is not a directory: $CWD"
fi

# No --interface flag on purpose: ttyd's default (no iface) makes libwebsockets bind every
# interface, which is what Railway needs. Passing an IP address here is undocumented
# behaviour and would turn a start-up guess into a start-up failure.
exec /usr/local/bin/ttyd \
    --port "$PORT" \
    --credential "$USERNAME:$PASSWORD" \
    --max-clients "$MAX_CLIENTS" \
    --check-origin \
    --debug 3 \
    --client-option 'theme={"background":"#0d1117","foreground":"#e6edf3","cursor":"#58a6ff","selectionBackground":"#264f78","black":"#484f58","red":"#ff7b72","green":"#3fb950","yellow":"#d29922","blue":"#58a6ff","magenta":"#bc8cff","cyan":"#39c5cf","white":"#b1bac4","brightBlack":"#6e7681","brightRed":"#ffa198","brightGreen":"#56d364","brightYellow":"#e3b341","brightBlue":"#79c0ff","brightMagenta":"#d2a8ff","brightCyan":"#56d4dd","brightWhite":"#f0f6fc"}' \
    --client-option 'fontFamily="DejaVu Sans Mono,Liberation Mono,Consolas,Menlo,monospace"' \
    --client-option 'fontSize=14' \
    --cwd "$CWD" \
    "$@"
ENTRYPOINT

RUN chmod 0755 /usr/local/bin/entrypoint.sh

# Prompt and banner are written once, with literal escapes: no deployment value is ever
# templated into a shell startup file, so .bashrc cannot be injected into or grow on restart.
# The banner reads /proc and nproc directly (no neofetch subprocess) and only runs for
# interactive shells, so scripts and non-interactive sessions stay silent.
RUN printf '%s\n' \
        "export PS1='\[\033[01;31m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\\$ '" \
        'free_mb() { local k; k=$(grep -m1 MemAvailable /proc/meminfo 2>/dev/null | tr -dc 0-9); [ -n "$k" ] && echo $((k / 1024)) || echo "?"; }' \
        'case $- in *i*) printf "\n  Debian %s | %s MB free RAM | %s CPU\n  tmux new -s work   htop   apt update\n\n" "$(cat /etc/debian_version 2>/dev/null || echo "?")" "$(free_mb)" "$(nproc 2>/dev/null || echo "?")" ;; esac' \
        >> /root/.bashrc

# Documentation only. The real port comes from Railway's PORT at runtime (default 8080).
EXPOSE 8080

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["bash"]
