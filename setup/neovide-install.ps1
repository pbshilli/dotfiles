param(
    [String]$PrjPath="$env:USERPROFILE\prj",
    [String]$NeovideVersion='0.17.5'
)

$AppPath = "$PrjPath\Neovide"

# If anything goes wrong, don't continue
$ErrorActionPreference = "Stop"

# Remove old Neovim install
Remove-Item -Path $AppPath -Recurse -Force -ErrorAction SilentlyContinue

# Set up Neovim
New-Item -Path $AppPath -ItemType Directory -Force
Invoke-WebRequest "https://github.com/neovide/neovide/releases/download/$NeovideVersion/neovide-windows-x86_64.zip" -OutFile "$PrjPath\neovide.zip"
Expand-Archive -Path  "$PrjPath\neovide.zip" -DestinationPath $AppPath
Remove-Item "$PrjPath\neovide.zip"

# Add Neovim to the user-level env:PATH (if not already added)
$EnvUserPath = [Environment]::GetEnvironmentVariable("Path", "User")
if (!($EnvUserPath.Contains($AppPath))) {
    [Environment]::SetEnvironmentVariable("Path", "$EnvUserPath;$AppPath", "User")
    $env:Path = "$env:Path;$AppPath"
}

# Set up Neovim context menu to point to this GUI
New-Item -Path "HKCU:\Software\Classes\*\shell" -Force
Push-Location -LiteralPath "HKCU:\Software\Classes\*\shell"
New-Item -Name "Edit with Neovim" -Force
New-Item -Path "Edit with Neovim" -Name command -Value "`"$AppPath\neovide.exe`" `"%1`"" -Force
New-ItemProperty -Path "Edit with Neovim" -Name Icon -Value "$AppPath\neovide.exe,0" -Force
Pop-Location
New-Item -Path "HKCU:\Software\Classes\Directory\shell" -Force
Push-Location -Path "HKCU:\Software\Classes\Directory\shell"
New-Item -Name "Open Neovim Here" -Force
New-Item -Path "Open Neovim Here" -Name command -Value "`"$AppPath\neovide.exe`" `"%1`"" -Force
New-ItemProperty -Path "Open Neovim Here" -Name Icon -Value "$AppPath\neovide.exe,0" -Force
Pop-Location
New-Item -Path "HKCU:\Software\Classes\Directory\Background\shell" -Force
Push-Location -Path "HKCU:\Software\Classes\Directory\Background\shell"
New-Item -Name "Open Neovim Here" -Force
New-Item -Path "Open Neovim Here" -Name command -Value "$AppPath\neovide.exe" -Force
New-ItemProperty -Path "Open Neovim Here" -Name Icon -Value "$AppPath\neovide.exe,0" -Force
Pop-Location
