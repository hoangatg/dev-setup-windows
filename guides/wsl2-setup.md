# 🐧 WSL2 Setup Guide

## Quick Install

```powershell
wsl --install -d Ubuntu-24.04
```

This installs WSL2 with Ubuntu 24.04 LTS. Restart your computer, then launch Ubuntu from Start menu.

---

## First Launch Setup

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install essentials
sudo apt install -y build-essential curl wget git unzip zip \
  software-properties-common apt-transport-https ca-certificates \
  gnupg lsb-release

# Install Zsh
sudo apt install -y zsh
chsh -s $(which zsh)

# Install Oh My Zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

---

## Essential Zsh Plugins

```bash
# Autosuggestions (fish-like)
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM}/plugins/zsh-autosuggestions

# Syntax highlighting
git clone https://github.com/zsh-users/zsh-syntax-highlighting ${ZSH_CUSTOM}/plugins/zsh-syntax-highlighting

# Edit ~/.zshrc and add plugins
plugins=(git zsh-autosuggestions zsh-syntax-highlighting docker kubectl npm node)
```

---

## Performance Optimization

Create `~/.wslconfig` on Windows (at `%UserProfile%\.wslconfig`):

```ini
[wsl2]
memory=8GB
processors=4
swap=4GB
localhostForwarding=true

[experimental]
autoMemoryReclaim=gradual
sparseVhd=true
```

> 💡 **Pro Tip**: Always work on files inside the Linux filesystem (`~/projects/`) not on `/mnt/c/` — this is 5-10x faster for disk operations.

---

## VS Code Integration

```powershell
# Install WSL extension (run from Windows)
code --install-extension ms-vscode-remote.remote-wsl
```

Then from WSL terminal: `code .` to open VS Code connected to WSL.
