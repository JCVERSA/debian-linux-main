# Debian Web Terminal on Railway

**A full Debian Bookworm Linux terminal in your browser — no SSH, no VPS, no local install.
Deploy in one click.**

[![Deploy on Railway](https://railway.app/button.svg)](https://railway.com/deploy/Z5QDGI?referralCode=ymuZUB&utm_medium=integration&utm_source=template&utm_campaign=generic)

![Debian Bookworm](https://img.shields.io/badge/Debian-Bookworm-d70751?logo=debian)
![Docker](https://img.shields.io/badge/Docker-Supported-blue?logo=docker)
![Railway](https://img.shields.io/badge/Deploy_on-Railway-blueviolet?logo=railway)

A password-protected web terminal powered by [ttyd](https://github.com/tsl0922/ttyd) on the
official Debian Bookworm slim image — with developer tools pre-installed and an optional
persistent volume so your files and packages survive every redeploy. Open a browser tab, log
in, and you have a real Linux box from any device, anywhere.

Self-host on Railway for **~$2–5/month** — a cheaper, faster-to-launch alternative to a $5/month
VPS, with automatic HTTPS, no SSH keys, and scale-to-zero billing when idle.

> [!IMPORTANT]
> **This project is published strictly for educational purposes.** It exists so people can
> learn and practise Linux. It is **not** intended to bypass security controls, payment
> systems, quotas, rate limits, or network restrictions, and it must not be used for any
> unlawful activity. Read the full [Acceptable Use](#-acceptable-use--educational-purpose-only)
> section before deploying.

---

## 📚 Acceptable Use — Educational Purpose Only

### Why this project exists

This image is a **learning tool**. It was built so that anyone — a student on a Chromebook, a
beginner who cannot afford a VPS, a developer on a locked-down corporate laptop — can open a
browser tab and practise real Linux on a real Debian system without installing anything locally
and without risking their own machine.

The intended uses are things like learning the shell and its commands, understanding file
permissions and users, practising package management with `apt`, writing and debugging shell
scripts, exploring networking tools, testing how a program behaves on a clean Debian Bookworm
system, and studying system administration in an environment that can be destroyed and rebuilt
at will.

That is the entire scope. If what you are trying to do is not *learning Linux* or *running
something of your own*, this project is probably not the right tool, and you should not use it
for that.

### What this project is NOT for

To be explicit, this project is **not** provided for, and must not be used for:

- **Bypassing access controls, authentication, or authorisation** on any system you do not own
  or have explicit written permission to test.
- **Evading payment, billing, quotas, or rate limits** on any platform or service — including
  using it to obtain free compute, storage, or bandwidth that a provider charges for.
- **Circumventing network restrictions, firewalls, content filters, or administrative policies**
  imposed by an employer, school, ISP, hosting provider, or government.
- **Illegal file sharing, copyright infringement, or distribution of unlawful material.**
- **Hosting, proxying, or relaying illegal content or services**, including malware, phishing
  infrastructure, spam tooling, or traffic destined for third parties.
- **Scanning, probing, attacking, or otherwise interfering with systems you do not own.**
- **Any activity that violates the terms of service of Railway**, the platform this image is
  designed to run on, or of any other provider involved.
- **Any activity that violates the laws of your jurisdiction** or the jurisdiction in which the
  container is physically running.

This list is illustrative, not exhaustive. The absence of a specific prohibition above does not
make an activity acceptable.

### Your responsibilities as the operator

If you deploy this image, **you** are the operator of that system, and the consequences of what
it does are yours. In particular you are responsible for:

1. **Securing the terminal.** The container runs a **root shell**. Anyone who reaches your URL
   *and* has your credentials has full control of the container, with your Railway account's
   network identity. Set a real password, do not reuse one from elsewhere, and do not publish
   your deployment URL.
2. **What executes inside it.** Anything you install, run, download, compile, or serve from the
   container is your action, not this project's. You are accountable for it.
3. **Complying with Railway's terms.** Using Railway resources in ways their terms forbid is a
   matter between you and Railway, regardless of what this README says. This project cannot
   grant you permissions Railway does not.
4. **Complying with the law.** "It was a sandbox" or "it was only a container" is not a defence.
   The container runs on real hardware, on a real network, in a real jurisdiction.
5. **Any data you place in it.** The container filesystem is ephemeral by default and is not a
   backup. Do not put sensitive personal data, credentials, or anything you cannot afford to
   lose into a deployment you do not control.

### Security notice

Deploying this image exposes a **password-protected root shell to the public internet** over
HTTPS. That is a significant amount of power behind a single password. Before going live:

- Set a non-trivial `PASSWORD`. There is no enforced minimum length, but a one-character
  password on a public hostname is functionally an open shell.
- Never publish your `*.up.railway.app` domain, screenshots containing it, or logs that include
  it. The URL is a secret in practice, because a weak password plus a known URL is full access.
- Rotate the password if you suspect the URL has leaked.
- Leave **Healthcheck Path** empty and keep **Replicas at 1** — see the deployment notes below.

The software is provided with **no warranty of any kind**, and no guarantee of suitability for
any purpose (see [License](#license)). If you need a hardened, audited, multi-user environment,
this is not it — use a properly administered VPS or a managed platform.

### Reporting misuse

If you find a deployment of this project being used for something unlawful or abusive, report it
to the host — Railway's abuse contact — and to the account owner. Do not attempt to access the
deployment yourself.

---

## Deploy in Under 2 Minutes

[![Deploy on Railway](https://railway.app/button.svg)](https://railway.com/deploy/Z5QDGI?referralCode=ymuZUB&utm_medium=integration&utm_source=template&utm_campaign=generic)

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

[![Deploy on Railway](https://railway.app/button.svg)](https://railway.com/deploy/Z5QDGI?referralCode=ymuZUB&utm_medium=integration&utm_source=template&utm_campaign=generic)

---

## How It Works

This project runs the official [`debian:bookworm-slim`](https://hub.docker.com/_/debian) image
and uses [ttyd](https://github.com/tsl0922/ttyd) to expose a bash shell over a password-protected
web interface. Railway serves it over HTTPS and injects the `PORT`. ttyd authenticates against
your `USERNAME` / `PASSWORD` and drops you straight into the shell.

---

## Resources

- [Railway Template](https://railway.com/deploy/Z5QDGI?referralCode=ymuZUB&utm_medium=integration&utm_source=template&utm_campaign=generic) — one-click deploy
- [ttyd](https://github.com/tsl0922/ttyd) — the web terminal server
- [Debian Bookworm image](https://hub.docker.com/_/debian) — official base image
- [Railway Volumes](https://docs.railway.com/volumes) — persistent storage setup
- [Railway Documentation](https://docs.railway.com)

---

## License

This project is provided as-is for deploying Debian on Railway. Debian, ttyd, and all bundled
tools retain their respective upstream licenses.

The image and documentation are supplied **without warranty of any kind**, express or implied,
including but not limited to the warranties of merchantability, fitness for a particular purpose,
and non-infringement. In no event shall the authors be liable for any claim, damages, or other
liability arising from, out of, or in connection with the software or its use. **You are solely
responsible for how you deploy and operate it**, including compliance with all applicable laws
and with the terms of service of any platform you run it on.
