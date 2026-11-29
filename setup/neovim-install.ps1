param(
    [String]$PrjPath="$env:USERPROFILE\prj",
    [String]$DotfilesLocalName='pbshilli-dotfiles',
    [String]$NeovimVersion='0.12.6'
)

$AppPath = "$PrjPath\Neovim"
$AppBinPath = "$AppPath\bin"

$InitVimPath = "$env:LOCALAPPDATA\nvim\init.vim"

# If anything goes wrong, don't continue
$ErrorActionPreference = "Stop"

# Remove old Neovim install
Remove-Item -Path $AppPath -Recurse -Force -ErrorAction SilentlyContinue

# Set up Neovim
New-Item -Path $PrjPath -ItemType Directory -Force
Invoke-WebRequest "https://github.com/neovim/neovim/releases/download/v$NeovimVersion/nvim-win64.zip" -OutFile "$PrjPath\nvim-win64.zip"
Expand-Archive -Path  "$PrjPath\nvim-win64.zip" -DestinationPath $PrjPath
Move-Item -Path  "$PrjPath\nvim-win64" -Destination $AppPath
Remove-Item "$PrjPath\nvim-win64.zip"

# Create a local init.vim if it doesn't exist
New-Item -Path "$env:LOCALAPPDATA\nvim" -ItemType Directory -Force
if (!(Test-Path $InitVimPath)) {
    New-Item $InitVimPath -Force
}

# Connect the Git dotfiles profile to the local profile
$GitProfileInLocal = Select-String -Path $InitVimPath -Pattern $DotfilesLocalName -SimpleMatch
if ($GitProfileInLocal -eq $null) {
    Add-Content -Path $InitVimPath -Value "source ~/git/$DotfilesLocalName/vim/init_nvim.vim" -Encoding ascii
}

# Download/install or update Neovim packages
# NOTE: pbshilli-dotfiles/start will autoload on Neovim start
#       pbshilli-dotfiles/opt will only load with :packadd
New-Item -Path "$env:LOCALAPPDATA\nvim-data\site\pack\pbshilli-dotfiles\start" -ItemType Directory -Force
Push-Location -Path "$env:LOCALAPPDATA\nvim-data\site\pack\pbshilli-dotfiles\start"

# Fuzzy file search
if (-not (Test-Path -Path fzf)) {
    git clone https://github.com/junegunn/fzf.git
} else {
    Push-Location -Path fzf
    git pull -p
    Pop-Location
}

# Color scheme
if (-not (Test-Path -Path Apprentice)) {
    git clone https://github.com/romainl/Apprentice.git
}
# Apprentice generates errors at current master as of 2026-11-28,
# so pull it back a bit
Push-Location -Path Apprentice
git fetch -p
git reset --hard cb051ec95d12fa34169bb384142b8e50e328cd97
Pop-Location

# File explorer
if (-not (Test-Path -Path vim-vinegar)) {
    git clone https://github.com/tpope/vim-vinegar.git
} else {
    Push-Location -Path vim-vinegar
    git pull -p
    Pop-Location
}
if (-not (Test-Path -Path vim-dispatch)) {
    git clone https://github.com/tpope/vim-dispatch.git
} else {
    Push-Location -Path vim-dispatch
    git pull -p
    Pop-Location
}

# CTAGS utility
if (-not (Test-Path -Path vim-gutentags)) {
git clone https://github.com/ludovicchabant/vim-gutentags.git
} else {
    Push-Location -Path vim-gutentags
    git pull -p
    Pop-Location
}

# Syntax highlighting
if (-not (Test-Path -Path vim-bitbake)) {
git clone https://github.com/kergoth/vim-bitbake.git
} else {
    Push-Location -Path vim-bitbake
    git pull -p
    Pop-Location
}

# Secure modelines
if (-not (Test-Path -Path securemodelines)) {
git clone https://github.com/ciaranm/securemodelines.git
} else {
    Push-Location -Path securemodelines
    git pull -p
    Pop-Location
}

Pop-Location

# Add Neovim to the user-level env:PATH (if not already added)
$EnvUserPath = [Environment]::GetEnvironmentVariable("Path", "User")
if (!($EnvUserPath.Contains($AppBinPath))) {
    [Environment]::SetEnvironmentVariable("Path", "$EnvUserPath;$AppBinPath", "User")
    $env:Path = "$env:Path;$AppBinPath"
}
