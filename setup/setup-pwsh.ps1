# Setup for PowerShell 7
param(
    [String]$GitPath="$env:USERPROFILE\git",
    [String]$DotfilesLocalName='pbshilli-dotfiles'
)

# If anything goes wrong, don't continue
$ErrorActionPreference = "Stop"

# Install modules from PowerShell Gallery
Set-PSRepository -Name 'PSGallery' -InstallationPolicy Trusted
Install-Module -Name PSFzf -Scope CurrentUser
Install-Module -Name posh-git -Scope CurrentUser

# Create a local profile if it doesn't exist
if (!(Test-Path $PROFILE)) {
    New-Item $PROFILE -Force
}

# Connect the Git dotfiles profiles to the local profile
$GitProfileInLocal = Select-String -Path $PROFILE -Pattern $DotfilesLocalName -SimpleMatch
if ($GitProfileInLocal -eq $null) {
    Add-Content -Path $PROFILE -Value ". $GitPath\$DotfilesLocalName\powershell\profile.ps1"
    Add-Content -Path $PROFILE -Value ". $GitPath\$DotfilesLocalName\powershell\profile-pwsh.ps1"
    Add-Content -Path $PROFILE -Value ". $GitPath\$DotfilesLocalName\powershell\fzf.ps1"
    Add-Content -Path $PROFILE -Value ". $GitPath\$DotfilesLocalName\powershell\posh-git.ps1"
}

# Connect the Git dotfiles profiles to the local profile
$RipgrepConfigPath = [Environment]::GetEnvironmentVariable("RIPGREP_CONFIG_PATH", "User")
if ($RipgrepConfigPath -eq $null) {
    [Environment]::SetEnvironmentVariable("RIPGREP_CONFIG_PATH", "$GitPath\$DotfilesLocalName\ripgrep\ripgrep.cfg", "User")
    $env:RIPGREP_CONFIG_PATH = "$GitPath\$DotfilesLocalName\ripgrep\ripgrep.cfg"
}
