# ⌨️ Terminal Setup Guide

## Overview

Transform the default Windows terminal into a beautiful, productive powerhouse with Windows Terminal, PowerShell 7.5, Oh My Posh, and essential CLI utilities.

---

## 🔧 Step 1: Install Windows Terminal

```powershell
winget install Microsoft.WindowsTerminal
```

Windows Terminal is the modern, GPU-accelerated terminal for Windows with:
- Multi-tab support
- Split panes
- Rich text rendering with Unicode and emoji
- GPU-accelerated text rendering
- Customizable themes, colors, and keybindings

---

## 🔧 Step 2: Install PowerShell 7.5

Windows ships with PowerShell 5.1, but **PowerShell 7.5** is the latest cross-platform version with major improvements:

```powershell
winget install Microsoft.PowerShell
```

After installation, set PowerShell 7 as your **default profile** in Windows Terminal:
1. Open Windows Terminal Settings (Ctrl+,)
2. Set "Default profile" to "PowerShell" (not "Windows PowerShell")

---

## 🎨 Step 3: Install Oh My Posh

Oh My Posh gives you a beautiful, informative prompt with Git status, language versions, and more.

```powershell
winget install JanDeDobbeleer.OhMyPosh
```

### Install a Nerd Font (Required)

Nerd Fonts add icons and glyphs to your terminal:

```powershell
oh-my-posh font install CascadiaCode
```

Set the font in Windows Terminal:
1. Settings → Profiles → Defaults → Appearance
2. Font face: `CaskaydiaCove Nerd Font`

### Configure Oh My Posh

Add to your PowerShell profile (`$PROFILE`):

```powershell
oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH\catppuccin_mocha.omp.json" | Invoke-Expression
```

Popular themes: `catppuccin_mocha`, `tokyo`, `paradox`, `atomic`, `gruvbox`

Browse all themes: `Get-PoshThemes`

---

## 🛠️ Step 4: Install CLI Utilities

Modern replacements for classic unix commands:

```powershell
# Smart cd replacement — remembers your directories
winget install ajeetdsouza.zoxide

# Fuzzy finder — search files, history, and more
winget install junegunn.fzf

# Better cat with syntax highlighting
winget install sharkdp.bat

# Ultra-fast search (like grep but 10x faster)
winget install BurntSushi.ripgrep.MSVC

# Better find
winget install sharkdp.fd

# Beautiful git diffs
winget install dandavison.delta

# Better ls with icons
winget install eza-community.eza
```

---

## ⚙️ Step 5: Configure PowerShell Profile

Create/edit your profile at `$PROFILE`:

```powershell
notepad $PROFILE
# Or with VS Code:
code $PROFILE
```

Copy the profile from [`configs/powershell/Microsoft.PowerShell_profile.ps1`](../configs/powershell/Microsoft.PowerShell_profile.ps1) or use the essentials below:

```powershell
# Oh My Posh prompt
oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH\catppuccin_mocha.omp.json" | Invoke-Expression

# Zoxide (smart cd)
Invoke-Expression (& { (zoxide init powershell | Out-String) })

# PSReadLine — better command line editing
Set-PSReadLineOption -PredictionSource HistoryAndPlugin
Set-PSReadLineOption -PredictionViewStyle ListView
Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete

# Aliases
Set-Alias -Name cat -Value bat -Option AllScope
Set-Alias -Name ls -Value eza -Option AllScope
Set-Alias -Name grep -Value rg -Option AllScope
Set-Alias -Name find -Value fd -Option AllScope
Set-Alias -Name g -Value git

# Quick navigation
function .. { Set-Location .. }
function ... { Set-Location ..\.. }
function proj { Set-Location D:\Projects }
```

---

## 🎯 Pro Tips

1. **Split panes**: `Alt+Shift+D` to split, `Alt+Arrow` to navigate
2. **Quick tab**: `Ctrl+Shift+T` for new tab, `Ctrl+Tab` to switch
3. **Search history**: `Ctrl+R` with PSReadLine for fuzzy history search
4. **Quake mode**: `Win+`` ` for dropdown terminal (enable in settings)
5. **Custom startup**: Set startup directory per profile in Terminal settings

---

## 📸 Result

After setup, your terminal will show:
- Git branch and status
- Current directory with icons
- Language runtime versions (Node, Python, Rust, etc.)
- Command execution time for slow commands
- Beautiful color scheme (Catppuccin Mocha)
