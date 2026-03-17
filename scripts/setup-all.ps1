#Requires -RunAsAdministrator
<#
.SYNOPSIS
    Ultimate Windows Developer Setup Script (March 2026)
.DESCRIPTION
    Installs and configures a complete developer environment on Windows.
    Uses winget for package management and includes latest 2026 tools.
.PARAMETER Categories
    Comma-separated list of categories to install.
    Valid: terminal,wsl,git,editors,ai,containers,javascript,python,databases,productivity,cloud,languages
    Default: all
.EXAMPLE
    .\setup-all.ps1
    .\setup-all.ps1 -Categories "terminal,git,editors,ai"
#>

param(
    [string]$Categories = "all"
)

$ErrorActionPreference = "Stop"

# --- Colors and Formatting ---
function Write-Step { param([string]$msg) Write-Host "`n✅ " -ForegroundColor Green -NoNewline; Write-Host $msg }
function Write-Info { param([string]$msg) Write-Host "   ℹ️  " -ForegroundColor Cyan -NoNewline; Write-Host $msg }
function Write-Warn { param([string]$msg) Write-Host "   ⚠️  " -ForegroundColor Yellow -NoNewline; Write-Host $msg }
function Write-Title { param([string]$msg) Write-Host "`n$('='*60)" -ForegroundColor Magenta; Write-Host "  $msg" -ForegroundColor Magenta; Write-Host "$('='*60)" -ForegroundColor Magenta }

# --- Header ---
Write-Host ""
Write-Host "  ╔══════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "  ║     🖥️  Dev Setup Windows 2026 — Full Installer     ║" -ForegroundColor Cyan
Write-Host "  ║        github.com/hoangatg/dev-setup-windows        ║" -ForegroundColor Cyan
Write-Host "  ╚══════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# --- Parse categories ---
$allCategories = @("terminal","wsl","git","editors","ai","containers","javascript","python","databases","productivity","cloud","languages")
if ($Categories -eq "all") {
    $selectedCategories = $allCategories
} else {
    $selectedCategories = $Categories -split "," | ForEach-Object { $_.Trim().ToLower() }
}

Write-Info "Selected categories: $($selectedCategories -join ', ')"
Write-Host ""

# --- Ensure winget is available ---
function Ensure-Winget {
    if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
        Write-Warn "winget not found. Installing App Installer..."
        Add-AppxPackage -RegisterByFamilyName -MainPackage Microsoft.DesktopAppInstaller_8wekyb3d8bbwe
        Start-Sleep -Seconds 3
    }
    Write-Step "winget is ready"
}

function Install-WingetPackage {
    param([string]$Id, [string]$Name)
    $installed = winget list --id $Id 2>$null | Select-String $Id
    if ($installed) {
        Write-Info "$Name is already installed — skipping"
    } else {
        Write-Info "Installing $Name..."
        winget install --id $Id --accept-source-agreements --accept-package-agreements --silent
    }
}

Ensure-Winget

# ============================================================
# TERMINAL SETUP
# ============================================================
if ($selectedCategories -contains "terminal") {
    Write-Title "⌨️  Terminal & Shell Setup"

    Install-WingetPackage "Microsoft.WindowsTerminal" "Windows Terminal"
    Install-WingetPackage "Microsoft.PowerShell" "PowerShell 7"
    Install-WingetPackage "JanDeDobbeleer.OhMyPosh" "Oh My Posh"

    # Install Nerd Font
    Write-Info "Installing CaskaydiaCove Nerd Font..."
    oh-my-posh font install CascadiaCode 2>$null

    # Install terminal utilities
    Install-WingetPackage "ajeetdsouza.zoxide" "zoxide"
    Install-WingetPackage "junegunn.fzf" "fzf"
    Install-WingetPackage "sharkdp.bat" "bat (better cat)"
    Install-WingetPackage "BurntSushi.ripgrep.MSVC" "ripgrep"
    Install-WingetPackage "sharkdp.fd" "fd (better find)"
    Install-WingetPackage "dandavison.delta" "delta (better diff)"
    Install-WingetPackage "eza-community.eza" "eza (better ls)"

    # Copy PowerShell profile
    $profileDir = Split-Path $PROFILE -Parent
    if (-not (Test-Path $profileDir)) { New-Item -ItemType Directory -Path $profileDir -Force | Out-Null }
    $scriptDir = $PSScriptRoot
    $configProfile = Join-Path (Split-Path $scriptDir -Parent) "configs\powershell\Microsoft.PowerShell_profile.ps1"
    if (Test-Path $configProfile) {
        Copy-Item $configProfile $PROFILE -Force
        Write-Step "PowerShell profile configured"
    }

    Write-Step "Terminal setup complete!"
}

# ============================================================
# WSL2 SETUP
# ============================================================
if ($selectedCategories -contains "wsl") {
    Write-Title "🐧 WSL2 Setup"

    Write-Info "Installing WSL2 with Ubuntu 24.04..."
    wsl --install -d Ubuntu-24.04 --no-launch 2>$null

    Write-Info "Setting WSL2 as default version..."
    wsl --set-default-version 2 2>$null

    Write-Step "WSL2 installed. Run 'wsl' to complete Ubuntu setup."
    Write-Warn "After first launch, run: sudo apt update && sudo apt upgrade -y"
}

# ============================================================
# GIT SETUP
# ============================================================
if ($selectedCategories -contains "git") {
    Write-Title "🔀 Git Setup"

    Install-WingetPackage "Git.Git" "Git"
    Install-WingetPackage "GitHub.cli" "GitHub CLI"

    # Configure Git
    $gitName = Read-Host "   Enter your Git name (or press Enter to skip)"
    if ($gitName) { git config --global user.name $gitName }

    $gitEmail = Read-Host "   Enter your Git email (or press Enter to skip)"
    if ($gitEmail) { git config --global user.email $gitEmail }

    # Set useful defaults
    git config --global init.defaultBranch main
    git config --global core.autocrlf true
    git config --global core.editor "code --wait"
    git config --global pull.rebase true
    git config --global push.autoSetupRemote true
    git config --global fetch.prune true
    git config --global diff.algorithm histogram
    git config --global merge.conflictstyle zdiff3
    git config --global rerere.enabled true
    git config --global column.ui auto
    git config --global branch.sort -committerdate

    # Useful aliases
    git config --global alias.co checkout
    git config --global alias.br branch
    git config --global alias.ci commit
    git config --global alias.st status
    git config --global alias.lg "log --oneline --graph --decorate --all -20"
    git config --global alias.last "log -1 HEAD --stat"
    git config --global alias.undo "reset HEAD~1 --mixed"

    Write-Step "Git configured with best practices!"
}

# ============================================================
# EDITORS SETUP
# ============================================================
if ($selectedCategories -contains "editors") {
    Write-Title "📝 Editor Setup"

    Install-WingetPackage "Microsoft.VisualStudioCode" "Visual Studio Code"
    Install-WingetPackage "Anysphere.Cursor" "Cursor (AI Editor)"

    # Install VS Code extensions
    Write-Info "Installing VS Code extensions..."
    $extensions = @(
        # AI
        "GitHub.copilot",
        "GitHub.copilot-chat",
        # Git
        "eamodio.gitlens",
        "mhutchie.git-graph",
        "GitHub.vscode-pull-request-github",
        # Code Quality
        "dbaeumer.vscode-eslint",
        "esbenp.prettier-vscode",
        "usernamehw.errorlens",
        "yoavbls.pretty-ts-errors",
        # DX
        "ms-vscode-remote.remote-wsl",
        "ms-vscode-remote.remote-containers",
        "ms-azuretools.vscode-docker",
        "bradlc.vscode-tailwindcss",
        "christian-kohler.path-intellisense",
        "wix.vscode-import-cost",
        "rangav.vscode-thunder-client",
        "Gruntfuggly.todo-tree",
        "streetsidesoftware.code-spell-checker",
        # Theme
        "catppuccin.catppuccin-vsc",
        "catppuccin.catppuccin-vsc-icons",
        "PKief.material-icon-theme"
    )

    foreach ($ext in $extensions) {
        code --install-extension $ext --force 2>$null
    }

    Write-Step "Editors setup complete with $($extensions.Count) extensions!"
}

# ============================================================
# AI TOOLS SETUP
# ============================================================
if ($selectedCategories -contains "ai") {
    Write-Title "🤖 AI Coding Tools Setup"

    # Ollama for local AI
    Install-WingetPackage "Ollama.Ollama" "Ollama (Local LLMs)"

    Write-Info "Pulling popular models for coding..."
    Write-Info "You can pull models later with: ollama pull <model>"

    # Claude Code
    Write-Info "Claude Code: Install via npm — npm install -g @anthropic-ai/claude-code"

    # Gemini CLI
    Write-Info "Gemini CLI: Install via npm — npm install -g @anthropic-ai/gemini-cli"

    Write-Step "AI tools setup complete!"
    Write-Info "GitHub Copilot: Enable in VS Code extensions (already installed if editors category was run)"
}

# ============================================================
# CONTAINERS SETUP
# ============================================================
if ($selectedCategories -contains "containers") {
    Write-Title "🐳 Container Setup"

    Install-WingetPackage "Docker.DockerDesktop" "Docker Desktop"
    Install-WingetPackage "Kubernetes.kubectl" "kubectl"
    Install-WingetPackage "Helm.Helm" "Helm"
    Install-WingetPackage "derailed.k9s" "k9s (Kubernetes TUI)"

    Write-Step "Container tools installed!"
    Write-Warn "Docker Desktop requires a restart. Enable WSL2 backend in Docker settings."
}

# ============================================================
# JAVASCRIPT SETUP
# ============================================================
if ($selectedCategories -contains "javascript") {
    Write-Title "🟢 JavaScript / TypeScript Setup"

    Install-WingetPackage "Schniz.fnm" "fnm (Fast Node Manager)"

    # Configure fnm
    Write-Info "Setting up fnm..."
    fnm install --lts 2>$null
    fnm default lts-latest 2>$null

    Install-WingetPackage "Oven-sh.Bun" "Bun"
    Install-WingetPackage "DenoLand.Deno" "Deno 2"

    # Install pnpm via npm
    Write-Info "Installing pnpm..."
    npm install -g pnpm@latest 2>$null

    # Install common global packages
    Write-Info "Installing TypeScript and common tools..."
    npm install -g typescript tsx turbo @biomejs/biome 2>$null

    Write-Step "JavaScript/TypeScript environment ready!"
}

# ============================================================
# PYTHON SETUP
# ============================================================
if ($selectedCategories -contains "python") {
    Write-Title "🐍 Python Setup"

    Install-WingetPackage "Python.Python.3.13" "Python 3.13"
    Install-WingetPackage "astral-sh.uv" "uv (Ultra-fast pip)"
    Install-WingetPackage "charliermarsh.Ruff" "Ruff (Fast Linter)"

    Write-Step "Python environment ready!"
    Write-Info "Use 'uv pip install' instead of 'pip install' for 10-100x faster installs"
}

# ============================================================
# DATABASES SETUP
# ============================================================
if ($selectedCategories -contains "databases") {
    Write-Title "🗄️ Database Setup"

    Install-WingetPackage "PostgreSQL.PostgreSQL" "PostgreSQL 17"
    Install-WingetPackage "dbeaver.dbeaver" "DBeaver (Database GUI)"

    Write-Info "Redis & MongoDB: Recommended to run via Docker"
    Write-Info "  docker run -d --name redis -p 6379:6379 redis:8-alpine"
    Write-Info "  docker run -d --name mongo -p 27017:27017 mongo:8"

    Write-Step "Database tools installed!"
}

# ============================================================
# PRODUCTIVITY SETUP
# ============================================================
if ($selectedCategories -contains "productivity") {
    Write-Title "⚡ Productivity Setup"

    Install-WingetPackage "Microsoft.PowerToys" "PowerToys"
    Install-WingetPackage "voidtools.Everything" "Everything Search"
    Install-WingetPackage "Obsidian.Obsidian" "Obsidian"
    Install-WingetPackage "ShareX.ShareX" "ShareX"
    Install-WingetPackage "7zip.7zip" "7-Zip"
    Install-WingetPackage "Notion.Notion" "Notion"

    Write-Step "Productivity tools installed!"
}

# ============================================================
# CLOUD SETUP
# ============================================================
if ($selectedCategories -contains "cloud") {
    Write-Title "☁️ Cloud CLI Setup"

    Install-WingetPackage "Amazon.AWSCLI" "AWS CLI v2"
    Install-WingetPackage "Microsoft.AzureCLI" "Azure CLI"
    Install-WingetPackage "Google.CloudSDK" "Google Cloud CLI"
    Install-WingetPackage "Hashicorp.Terraform" "Terraform"

    Write-Step "Cloud CLIs installed!"
}

# ============================================================
# LANGUAGES SETUP
# ============================================================
if ($selectedCategories -contains "languages") {
    Write-Title "🦀 Additional Languages Setup"

    Install-WingetPackage "Rustlang.Rustup" "Rust (via rustup)"
    Install-WingetPackage "GoLang.Go" "Go"
    Install-WingetPackage "Microsoft.DotNet.SDK.9" ".NET 9 SDK"

    Write-Step "Languages installed!"
}

# --- Summary ---
Write-Host ""
Write-Host "  ╔══════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "  ║           ✅ Setup Complete! 🎉                     ║" -ForegroundColor Green
Write-Host "  ║                                                      ║" -ForegroundColor Green
Write-Host "  ║   Please restart your terminal to apply changes.     ║" -ForegroundColor Green
Write-Host "  ║                                                      ║" -ForegroundColor Green
Write-Host "  ║   ⭐ Star the repo if this helped!                   ║" -ForegroundColor Green
Write-Host "  ║   github.com/hoangatg/dev-setup-windows              ║" -ForegroundColor Green
Write-Host "  ╚══════════════════════════════════════════════════════╝" -ForegroundColor Green
Write-Host ""
