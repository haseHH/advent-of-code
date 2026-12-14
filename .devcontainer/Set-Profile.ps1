#!/usr/bin/env pwsh
#Requires -Version 7

# Prepare central profile script
$profilePath = '/home/vscode/.config/powershell'
New-Item -ItemType Directory -Path $profilePath `
  -ErrorAction SilentlyContinue | Out-Null
Out-File -FilePath "${profilePath}/profile.ps1" -InputObject @"
#!/usr/bin/env pwsh
#Requires -Version 7

"@

# Link profile script in contexts for normal PowerShell...
New-Item -ItemType SymbolicLink -Target "${profilePath}/profile.ps1" `
  -Path "${profilePath}/Microsoft.PowerShell_profile.ps1" -Force | Out-Null
# ...as well as the integrated extension host
New-Item -ItemType SymbolicLink -Target "${profilePath}/profile.ps1" `
  -Path "${profilePath}/Microsoft.VSCode_profile.ps1" -Force | Out-Null

# Install Oh My Posh
(Invoke-WebRequest -Uri 'https://ohmyposh.dev/install.sh').Content | bash -s
$ohmyposhThemeUri = 'https://raw.githubusercontent.com/haseHH/configs/refs/heads/main/oh-my-posh.json'
Invoke-WebRequest -Uri $ohmyposhThemeUri -OutFile '/home/vscode/.oh-my-posh.json'
# Enable in pwsh
Out-File -FilePath "${profilePath}/profile.ps1" -Append `
  -InputObject 'oh-my-posh init pwsh --config ~/.oh-my-posh.json | Invoke-Expression'
# Enable in bash too, for completeness' sake
# Because We Are Respectful In This House /ref
Out-File -FilePath '/home/vscode/.bashrc' -Append `
  -InputObject 'eval "$(oh-my-posh init bash --config ~/.oh-my-posh.json)"'
