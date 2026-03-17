# 🔀 Git Setup Guide

## Install

```powershell
winget install Git.Git
winget install GitHub.cli
winget install dandavison.delta
```

---

## Configuration

```powershell
# Identity
git config --global user.name "Your Name"
git config --global user.email "your@email.com"

# Defaults (2026 best practices)
git config --global init.defaultBranch main
git config --global core.autocrlf true
git config --global core.editor "code --wait"
git config --global pull.rebase true
git config --global push.autoSetupRemote true
git config --global fetch.prune true
git config --global rerere.enabled true
git config --global column.ui auto
git config --global branch.sort -committerdate
git config --global diff.algorithm histogram
git config --global merge.conflictstyle zdiff3

# Delta for beautiful diffs
git config --global core.pager delta
git config --global interactive.diffFilter "delta --color-only"
git config --global delta.navigate true
git config --global delta.dark true
git config --global delta.line-numbers true
git config --global delta.side-by-side true
```

---

## SSH Key Setup

```powershell
# Generate Ed25519 key (most secure)
ssh-keygen -t ed25519 -C "your@email.com"

# Start SSH agent
Get-Service -Name ssh-agent | Set-Service -StartupType Automatic
Start-Service ssh-agent

# Add key
ssh-add $env:USERPROFILE\.ssh\id_ed25519

# Copy public key to clipboard
Get-Content $env:USERPROFILE\.ssh\id_ed25519.pub | Set-Clipboard
```

Then add to GitHub: Settings → SSH and GPG keys → New SSH key

---

## Useful Aliases

```powershell
git config --global alias.co checkout
git config --global alias.br branch
git config --global alias.ci commit
git config --global alias.st status
git config --global alias.lg "log --oneline --graph --decorate --all -20"
git config --global alias.last "log -1 HEAD --stat"
git config --global alias.undo "reset HEAD~1 --mixed"
git config --global alias.amend "commit --amend --no-edit"
git config --global alias.wip "commit -am 'WIP'"
```

---

## GitHub CLI Quick Start

```powershell
# Login
gh auth login

# Clone repos
gh repo clone owner/repo

# Create PR
gh pr create --fill

# View PR status
gh pr status
```
