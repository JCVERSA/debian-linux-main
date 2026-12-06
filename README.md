# Debian Web Terminal on Railway

**A full Debian Bookworm Linux terminal in your browser — no SSH, no VPS, no local install.
Deploy in one click.**

[![Deploy on Railway](https://railway.app/button.svg)](https://railway.com/deploy/debian-web-terminal)

![Debian Bookworm](https://img.shields.io/badge/Debian-Bookworm-d70751?logo=debian)
![Docker](https://img.shields.io/badge/Docker-Supported-blue?logo=docker)
![Railway](https://img.shields.io/badge/Deploy_on-Railway-blueviolet?logo=railway)

A password-protected web terminal powered by [ttyd](https://github.com/tsl0922/ttyd) on the
official Debian Bookworm slim image — with developer tools pre-installed and an optional
persistent volume so your files and packages survive every redeploy. Open a browser tab, log
in, and you have a real Linux box from any device, anywhere.

Self-host on Railway for **~$2–5/month** — a cheaper, faster-to-launch alternative to a $5/month
VPS, with automatic HTTPS, no SSH keys, and scale-to-zero billing when idle.

---

## Deploy in Under 2 Minutes

[![Deploy on Railway](https://railway.app/button.svg)](https://railway.com/deploy/debian-web-terminal)

1. Click **Deploy on Railway** — the container builds automatically (~1 minute)
2. Set `USERNAME` and `PASSWORD` in the Variables tab to secure your terminal
3. *(Optional)* Add a Railway volume mounted at `/root` for persistent files and packages
4. Open your Railway URL, log in, and you're in a full Debian shell

No SSH client. No key pairs. No local install. Works from a phone, tablet, or any browser.

---

## Features

- 🐧 **Official Debian Bookworm slim** base image
- 🔒 **Password-protected** web terminal via ttyd
- 💻 **Pre-installed dev tools** — git, curl, wget, python3, pip, build-essential
- 💾 **Optional persistence** — mount a volume to keep files and packages across redeploys
- 🔐 **Automatic HTTPS** — every Railway deployment is served over TLS
- 📱 **Any device** — works from a browser on desktop, phone, or Chromebook
- ⚡ **Scale to zero** — costs almost nothing when idle, unlike an always-on VPS

---

## Environment Variables

| Variable | Required | Description |
|----------|----------|-------------|
| `USERNAME` | ✅ Yes | Login username for the web terminal |
| `PASSWORD` | ✅ Yes | Login password — use a strong value; this guards full shell access |
| `PORT` | Auto | Port ttyd listens on — injected by Railway automatically |

> ⚠️ **Always set a strong `USERNAME` and `PASSWORD` before deploying.** The web terminal grants
> full shell access to the container — anyone with the URL and credentials controls the box.
> Never deploy with blank or default credentials.

---

## Pre-Installed Tools

The image ships ready to use with:

- `git` — version control
- `curl` / `wget` — downloads and HTTP requests
- `python3` / `python3-pip` — Python runtime and package manager
- `build-essential` — compilers and build tools for source packages
- `neofetch` — system info display on login
- `ttyd` — the web terminal server

Need more? It's a full Debian environment — `apt update && apt install <package>` for anything
in the Debian repositories.

---

## Persistence

By default the container is **ephemeral** — every redeploy gives you a clean Debian box.

To make it durable, add a **Railway volume mounted at `/root`** (or `/home`). Installed packages,
cloned repositories, and shell history will then survive redeploys, turning the throwaway terminal
into a persistent cloud workspace.

---

## Common Use Cases

- **Online Linux terminal in the browser** — a real Debian shell from any device with nothing to
  install locally; ideal on locked-down work machines or Chromebooks
- **Cloud development environment** — a persistent dev box with git and python pre-installed;
  clone repos and run scripts from anywhere
- **Learn Linux safely** — a disposable environment to practice bash, permissions, and package
  management without touching your own machine
- **Test shell scripts and CLI tools** — verify behaviour on a clean Debian box, then tear it down
- **Lightweight VPS alternative** — for occasional terminal needs, a scale-to-zero Railway box
  costs a fraction of an always-on VPS

---

## Why Railway?

Railway is a singular platform to deploy your infrastructure stack. It handles Docker builds,
HTTPS, environment variables, persistent volumes, and scaling — so you get a browser-accessible
Linux terminal in under two minutes with zero server administration and no SSH to manage.

[![Deploy on Railway](https://railway.app/button.svg)](https://railway.com/deploy/debian-web-terminal)

---

## How It Works

This project runs the official [`debian:bookworm-slim`](https://hub.docker.com/_/debian) image
and uses [ttyd](https://github.com/tsl0922/ttyd) to expose a bash shell over a password-protected
web interface. Railway serves it over HTTPS and injects the `PORT`. ttyd authenticates against
your `USERNAME` / `PASSWORD` and drops you straight into the shell.

---

## Resources

- [Railway Template](https://railway.com/deploy/debian-web-terminal) — one-click deploy
- [ttyd](https://github.com/tsl0922/ttyd) — the web terminal server
- [Debian Bookworm image](https://hub.docker.com/_/debian) — official base image
- [Railway Volumes](https://docs.railway.com/volumes) — persistent storage setup
- [Railway Documentation](https://docs.railway.com)

---

## License

This project is provided as-is for deploying Debian on Railway. Debian, ttyd, and all bundled
tools retain their respective upstream licenses.
