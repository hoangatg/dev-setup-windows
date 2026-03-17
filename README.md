<div align="center">

# 🖥️ Dev Setup Windows 2026

### The Ultimate Developer Environment Setup Guide for Windows

**One Command Setup · Latest 2026 Tools · Copy & Paste Ready**

Transform your Windows machine into a world-class development environment in minutes, not hours.

---

[![Stars](https://img.shields.io/github/stars/hoangatg/dev-setup-windows?style=for-the-badge&logo=github&color=yellow)](https://github.com/hoangatg/dev-setup-windows/stargazers)
[![Forks](https://img.shields.io/github/forks/hoangatg/dev-setup-windows?style=for-the-badge&logo=github&color=blue)](https://github.com/hoangatg/dev-setup-windows/network)
[![Issues](https://img.shields.io/github/issues/hoangatg/dev-setup-windows?style=for-the-badge&logo=github&color=green)](https://github.com/hoangatg/dev-setup-windows/issues)
[![Last Commit](https://img.shields.io/github/last-commit/hoangatg/dev-setup-windows?style=for-the-badge&logo=github&color=purple)](https://github.com/hoangatg/dev-setup-windows/commits)

[**Quick Start**](#-quick-start) · [**Full Guide**](#-detailed-guides) · [**Scripts**](#-automation-scripts) · [**Configs**](#-config-files)

</div>

---

## ⚡ Quick Start

Run this single command in **PowerShell (Admin)** to install everything:

```powershell
irm https://raw.githubusercontent.com/hoangatg/dev-setup-windows/main/scripts/setup-all.ps1 | iex
```

Or clone and run locally:

```powershell
git clone https://github.com/hoangatg/dev-setup-windows.git
cd dev-setup-windows
.\scripts\setup-all.ps1
```

---

## 🤔 Why This Guide?

Most Windows setup guides are **outdated, incomplete, or just a list of links**. This is different:

| Others | This Guide |
|:---:|:---:|
| 🕐 Written for Windows 10 era | 🆕 Updated for Windows 11 24H2 (March 2026) |
| 📝 Manual download & click | ⚡ One-command automated setup with winget |
| 🗂️ Just a tool list | 📊 Complete configs + optimizations included |
| 🤷 No AI tools | 🤖 Latest AI coding tools (Copilot, Claude Code, Gemini CLI) |
| 💤 Stock terminal | ✨ Beautiful, customized terminal with Oh My Posh |

> 💡 **This guide leverages 2026 technologies**: WSL2 with Ubuntu 24.04, PowerShell 7.5, Windows Terminal 1.21, winget configurations, AI-first development, and Dev Drive for 30% faster builds.

---

## 📚 What Gets Installed

### 🔧 Core Development

| Category | Tools | Guide |
|----------|-------|-------|
| **Terminal** | Windows Terminal, PowerShell 7.5, Oh My Posh, Nerd Fonts | [Terminal Setup](guides/terminal-setup.md) |
| **WSL2** | Ubuntu 24.04 LTS, Zsh, Oh My Zsh, dev tools | [WSL2 Setup](guides/wsl2-setup.md) |
| **Git** | Git 2.47+, GPG signing, SSH keys, Git aliases | [Git Setup](guides/git-setup.md) |
| **Editors** | VS Code, Cursor, essential extensions | [Editor Setup](guides/editor-setup.md) |

### 🤖 AI-Powered Development

| Category | Tools | Guide |
|----------|-------|-------|
| **AI Coding** | GitHub Copilot, Claude Code, Gemini CLI, Aider | [AI Tools Setup](guides/ai-tools-setup.md) |
| **Local AI** | Ollama, LM Studio, Open WebUI | [Local AI Setup](guides/local-ai-setup.md) |

### 🐳 DevOps & Infrastructure

| Category | Tools | Guide |
|----------|-------|-------|
| **Containers** | Docker Desktop, Podman, kubectl, Helm | [Container Setup](guides/container-setup.md) |
| **Cloud CLIs** | AWS CLI v2, Azure CLI, Google Cloud CLI, Terraform | [Cloud Setup](guides/cloud-setup.md) |

### 🌐 Web & Mobile Development

| Category | Tools | Guide |
|----------|-------|-------|
| **JavaScript** | Node.js 22 LTS (via fnm), Bun 1.2, pnpm 9, Deno 2 | [JavaScript Setup](guides/javascript-setup.md) |
| **Python** | Python 3.13, uv (ultra-fast pip), pyenv-win, Ruff | [Python Setup](guides/python-setup.md) |
| **Other Languages** | Rust, Go 1.23, Java 23 (GraalVM), .NET 9 | [Languages Setup](guides/languages-setup.md) |

### 🛠️ Productivity & System

| Category | Tools | Guide |
|----------|-------|-------|
| **Productivity** | PowerToys, Everything Search, Raycast alternative | [Productivity Setup](guides/productivity-setup.md) |
| **Databases** | PostgreSQL 17, Redis 8, MongoDB 8, DBeaver | [Database Setup](guides/database-setup.md) |
| **System** | Dev Drive, Performance tweaks, Privacy settings | [System Setup](guides/system-setup.md) |

---

## 📖 Detailed Guides

Each guide includes step-by-step instructions, configs, and pro tips:

1. 🖥️ [System Setup & Dev Drive](guides/system-setup.md) — Windows optimization and Dev Drive for 30% faster builds
2. ⌨️ [Terminal Setup](guides/terminal-setup.md) — Beautiful, productive terminal with Oh My Posh themes
3. 🐧 [WSL2 Setup](guides/wsl2-setup.md) — Full Linux dev environment inside Windows
4. 🔀 [Git Setup](guides/git-setup.md) — Git configuration, SSH keys, GPG signing
5. 📝 [Editor Setup](guides/editor-setup.md) — VS Code + Cursor with must-have extensions
6. 🤖 [AI Tools Setup](guides/ai-tools-setup.md) — AI coding assistants for 10x productivity
7. 🧠 [Local AI Setup](guides/local-ai-setup.md) — Run LLMs locally with Ollama
8. 🐳 [Container Setup](guides/container-setup.md) — Docker, Kubernetes, container workflows
9. ☁️ [Cloud Setup](guides/cloud-setup.md) — AWS, Azure, GCP CLI tools + Terraform
10. 🟢 [JavaScript Setup](guides/javascript-setup.md) — Node.js, Bun, pnpm, TypeScript
11. 🐍 [Python Setup](guides/python-setup.md) — Python with uv, virtual envs, Ruff linter
12. 🦀 [Languages Setup](guides/languages-setup.md) — Rust, Go, Java, .NET
13. ⚡ [Productivity Setup](guides/productivity-setup.md) — PowerToys, shortcuts, workflow tools
14. 🗄️ [Database Setup](guides/database-setup.md) — PostgreSQL, Redis, MongoDB, GUI tools

---

## 🤖 Automation Scripts

### Install Everything

```powershell
# Full setup (all categories)
.\scripts\setup-all.ps1

# Selective setup (choose categories)
.\scripts\setup-all.ps1 -Categories "terminal,git,editors,ai"
```

### Individual Scripts

| Script | Description | Command |
|--------|-------------|---------|
| `setup-terminal.ps1` | Terminal + PowerShell + Oh My Posh | `.\scripts\setup-terminal.ps1` |
| `setup-wsl.ps1` | WSL2 + Ubuntu + Zsh | `.\scripts\setup-wsl.ps1` |
| `setup-git.ps1` | Git + SSH + GPG | `.\scripts\setup-git.ps1` |
| `setup-editors.ps1` | VS Code + Cursor + Extensions | `.\scripts\setup-editors.ps1` |
| `setup-ai-tools.ps1` | AI coding assistants | `.\scripts\setup-ai-tools.ps1` |
| `setup-containers.ps1` | Docker + kubectl + Helm | `.\scripts\setup-containers.ps1` |
| `setup-javascript.ps1` | Node.js + Bun + pnpm | `.\scripts\setup-javascript.ps1` |
| `setup-python.ps1` | Python + uv + Ruff | `.\scripts\setup-python.ps1` |
| `setup-databases.ps1` | PostgreSQL + Redis + MongoDB | `.\scripts\setup-databases.ps1` |
| `setup-productivity.ps1` | PowerToys + utilities | `.\scripts\setup-productivity.ps1` |

---

## 📁 Config Files

Ready-to-use configuration files:

| Config | Description | Path |
|--------|-------------|------|
| Windows Terminal | Beautiful theme with Catppuccin Mocha | [`configs/windows-terminal/settings.json`](configs/windows-terminal/settings.json) |
| PowerShell Profile | Oh My Posh + aliases + functions | [`configs/powershell/Microsoft.PowerShell_profile.ps1`](configs/powershell/Microsoft.PowerShell_profile.ps1) |
| VS Code Settings | Optimized settings with AI integrations | [`configs/vscode/settings.json`](configs/vscode/settings.json) |
| VS Code Extensions | Curated extension list | [`configs/vscode/extensions.json`](configs/vscode/extensions.json) |
| Git Config | Global config with useful aliases | [`configs/git/.gitconfig`](configs/git/.gitconfig) |

---

## 🧰 Full Tool List (March 2026)

<details>
<summary><b>Click to expand — 80+ tools organized by category</b></summary>

### Terminal & Shell
- **Windows Terminal 1.21** — Multi-tab, GPU-accelerated terminal
- **PowerShell 7.5** — Cross-platform task automation
- **Oh My Posh** — Beautiful prompt themes with Nerd Fonts
- **Starship** — Alternative minimal prompt
- **Zoxide** — Smart `cd` replacement
- **fzf** — Fuzzy finder for files and history

### Code Editors & IDEs
- **Visual Studio Code** — Extensible code editor
- **Cursor** — AI-first code editor
- **JetBrains Toolbox** — Gateway to IntelliJ, WebStorm, PyCharm, etc.
- **Neovim** — Terminal-based editor for power users

### AI Coding Assistants (2026)
- **GitHub Copilot** — AI pair programming (GPT-5.4 powered)
- **Claude Code** — Agentic AI coding (Claude Sonnet 4.6)
- **Gemini CLI** — Google's AI coding in terminal (Gemini 3.1 Pro)
- **Aider** — Git-integrated AI coding assistant
- **Ollama** — Run LLMs locally (Llama 4 Maverick, Qwen 3, etc.)
- **LM Studio** — GUI for local AI models
- **Open WebUI** — ChatGPT-like interface for local models

### Version Control
- **Git 2.47** — Distributed version control
- **GitHub CLI (gh)** — GitHub from the terminal
- **GitKraken** — Visual Git client
- **Delta** — Beautiful git diff viewer

### Containers & Orchestration
- **Docker Desktop** — Container management
- **Podman** — Rootless container alternative
- **kubectl** — Kubernetes CLI
- **Helm** — Kubernetes package manager
- **k9s** — Terminal UI for Kubernetes
- **Lens** — Kubernetes IDE

### Cloud & Infrastructure
- **AWS CLI v2** — Amazon Web Services
- **Azure CLI** — Microsoft Azure
- **Google Cloud CLI** — Google Cloud Platform
- **Terraform 1.10** — Infrastructure as Code
- **Pulumi** — IaC with real programming languages

### JavaScript / TypeScript
- **Node.js 22 LTS** — JavaScript runtime (via fnm)
- **Bun 1.2** — Ultra-fast JS runtime + bundler
- **pnpm 9** — Fast, disk-efficient package manager
- **Deno 2** — Modern JavaScript/TypeScript runtime
- **fnm** — Fast Node version manager

### Python
- **Python 3.13** — Latest stable Python
- **uv** — Ultra-fast pip replacement by Astral
- **Ruff** — Lightning-fast Python linter (Rust-based)
- **pyenv-win** — Python version manager

### Other Languages
- **Rust** — Systems programming (via rustup)
- **Go 1.23** — Efficient compiled language
- **Java 23** — GraalVM Native Image
- **.NET 9** — Cross-platform framework

### Databases
- **PostgreSQL 17** — Relational database
- **Redis 8** — In-memory data store
- **MongoDB 8** — Document database
- **DBeaver** — Universal database GUI
- **DBngin** — One-click local database

### Productivity
- **PowerToys** — Windows utilities suite
- **Everything Search** — Instant file search
- **Obsidian** — Knowledge management
- **WinRAR / 7-Zip** — Archive management
- **ShareX** — Screenshot & screen recording

### Communication
- **Slack** — Team communication
- **Discord** — Community & voice chat
- **Zoom** — Video conferencing

### Design
- **Figma** — Collaborative design
- **Excalidraw** — Quick diagrams

### Browsers
- **Microsoft Edge** — Chromium-based with AI
- **Firefox Developer Edition** — Web development
- **Arc Browser** — Modern productivity browser

</details>

---

## ❓ FAQ

<details>
<summary><b>What version of Windows do I need?</b></summary>

Windows 11 version 23H2 or later (24H2 recommended). Windows 10 works for most tools but some features like Dev Drive require Windows 11.

</details>

<details>
<summary><b>Can I pick and choose what to install?</b></summary>

Yes! Run the main script with `-Categories` flag to select specific categories, or run individual setup scripts for granular control.

</details>

<details>
<summary><b>Will this break my existing setup?</b></summary>

No. The scripts check for existing installations and skip already-installed tools. Your existing configs are backed up before any changes.

</details>

<details>
<summary><b>How long does the full setup take?</b></summary>

About 15-30 minutes depending on your internet speed. The scripts run in parallel where possible.

</details>

<details>
<summary><b>Is WSL2 required?</b></summary>

No, but highly recommended. WSL2 provides a native Linux environment that's essential for modern web development, Docker, and most open-source tools.

</details>

---

## 🤝 Contributing

We welcome contributions! See [CONTRIBUTING.md](CONTRIBUTING.md) for details.

### How to Contribute

1. **Fork** this repository
2. Add your tool/config suggestion
3. Follow the guide template format
4. Submit a **Pull Request**

---

## 🌟 Related Projects

| Project | Description |
|---------|-------------|
| [AI Agent Toolkit](https://github.com/hoangatg/ai-agent-toolkit) | 43 Agents · 95 Skills · 37 Workflows for AI coding assistants |
| [Awesome AI Prompts 2026](https://github.com/hoangatg/awesome-ai-prompts-2026) | 62 Battle-Tested AI Prompts for GPT-5.4, Claude Sonnet 4.6, Gemini 3.1 Pro |
| [Cursor Rules Collection](https://github.com/hoangatg/cursor-rules-collection) | 46 Production-Ready Rules for Cursor IDE |

---

<div align="center">

### ☕ Support This Project

If this setup guide saves you time, consider supporting!

[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support%20Me-F16061?style=for-the-badge&logo=ko-fi&logoColor=white)](https://ko-fi.com/hoangatg)

---

### ⭐ Star this repo to help other developers discover it!

**A great dev setup is the foundation of great code.**

---

**Built with ❤️ for Windows developers**

[Report Bug](https://github.com/hoangatg/dev-setup-windows/issues) · [Request Tool](https://github.com/hoangatg/dev-setup-windows/issues) · [Discussions](https://github.com/hoangatg/dev-setup-windows/discussions)

</div>
