# 📝 Editor Setup Guide

## VS Code Setup

```powershell
winget install Microsoft.VisualStudioCode
```

### Must-Have Extensions (2026)

```powershell
# AI Coding
code --install-extension GitHub.copilot
code --install-extension GitHub.copilot-chat

# Git
code --install-extension eamodio.gitlens
code --install-extension mhutchie.git-graph
code --install-extension GitHub.vscode-pull-request-github

# Code Quality
code --install-extension dbaeumer.vscode-eslint
code --install-extension esbenp.prettier-vscode
code --install-extension usernamehw.errorlens
code --install-extension yoavbls.pretty-ts-errors

# Remote Development
code --install-extension ms-vscode-remote.remote-wsl
code --install-extension ms-vscode-remote.remote-containers
code --install-extension ms-azuretools.vscode-docker

# DX Utilities
code --install-extension bradlc.vscode-tailwindcss
code --install-extension christian-kohler.path-intellisense
code --install-extension wix.vscode-import-cost
code --install-extension rangav.vscode-thunder-client
code --install-extension Gruntfuggly.todo-tree
code --install-extension streetsidesoftware.code-spell-checker

# Theme
code --install-extension catppuccin.catppuccin-vsc
code --install-extension catppuccin.catppuccin-vsc-icons
```

### Recommended Settings

Copy [`configs/vscode/settings.json`](../configs/vscode/settings.json) to your VS Code settings, or configure manually via `Ctrl+,`.

---

## Cursor Setup

```powershell
winget install Anysphere.Cursor
```

Cursor is an AI-first code editor built on VS Code with:
- Native AI chat and inline editing
- Multi-model support (GPT-5.4, Claude Sonnet 4.6, Gemini 3.1 Pro)
- Tab completion with project-wide context
- Agent mode for complex tasks

> 💡 **Tip**: Import your VS Code settings and extensions into Cursor via Settings → Import from VS Code
