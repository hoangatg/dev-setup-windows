# Oh My Posh prompt
oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH\catppuccin_mocha.omp.json" | Invoke-Expression

# Zoxide (smart cd)
Invoke-Expression (& { (zoxide init powershell | Out-String) })

# PSReadLine — better command line editing
Set-PSReadLineOption -PredictionSource HistoryAndPlugin
Set-PSReadLineOption -PredictionViewStyle ListView
Set-PSReadLineOption -EditMode Windows
Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete
Set-PSReadLineKeyHandler -Key UpArrow -Function HistorySearchBackward
Set-PSReadLineKeyHandler -Key DownArrow -Function HistorySearchForward

# Aliases
Set-Alias -Name g -Value git
Set-Alias -Name k -Value kubectl
Set-Alias -Name d -Value docker
Set-Alias -Name tf -Value terraform
Set-Alias -Name py -Value python

# Modern CLI replacements (if installed)
if (Get-Command bat -ErrorAction SilentlyContinue) { Set-Alias -Name cat -Value bat -Option AllScope }
if (Get-Command eza -ErrorAction SilentlyContinue) {
    function ls { eza --icons --group-directories-first @args }
}
if (Get-Command rg -ErrorAction SilentlyContinue) { Set-Alias -Name grep -Value rg -Option AllScope }
if (Get-Command fd -ErrorAction SilentlyContinue) { Set-Alias -Name find -Value fd -Option AllScope }

# Quick navigation
function .. { Set-Location .. }
function ... { Set-Location ..\.. }
function .... { Set-Location ..\..\.. }
function proj { Set-Location D:\Projects }
function home { Set-Location $env:USERPROFILE }

# Git shortcuts
function gs { git status }
function ga { git add @args }
function gc { git commit -m @args }
function gp { git push }
function gl { git log --oneline --graph --decorate -20 }
function gd { git diff @args }
function gco { git checkout @args }

# Docker shortcuts
function dps { docker ps @args }
function dcu { docker compose up -d @args }
function dcd { docker compose down @args }
function dcl { docker compose logs -f @args }

# Useful functions
function which { Get-Command @args | Select-Object -ExpandProperty Source }
function mkcd { param([string]$dir) New-Item -ItemType Directory -Force $dir | Out-Null; Set-Location $dir }
function touch { param([string]$file) New-Item -ItemType File -Force $file | Out-Null }
function ports { Get-NetTCPConnection -State Listen | Sort-Object LocalPort | Format-Table -AutoSize }
function weather { (Invoke-WebRequest "wttr.in?format=3" -UseBasicParsing).Content }

# Environment
$env:EDITOR = "code --wait"
$env:PAGER = "bat"
