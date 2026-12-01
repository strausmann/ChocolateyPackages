$ErrorActionPreference = 'Stop'

# --- Source / package info ---
$url          = 'https://public-cdn.bblmw.com/upgrade/cyber-brick/updates/Release_win32_x64/versions/0.7.0/cyber-brick-v0.7.0-win32-x64.exe'
$checksum     = '46ee03d04de638543565e031ca7b646446419987d8753cb285cabf4cc0af3880b2f88d39cf81d61b48b29b4d1cb44cd849b92390ab7d777b06b13d4d624d1566'
$checksumType = 'sha512'

# --- Target paths (per-user installation observed) ---
$installDir = Join-Path $env:LOCALAPPDATA 'Programs\CyberBrick'
$exePath    = Join-Path $installDir 'CyberBrick.exe'
$uninstPath = Join-Path $installDir 'Uninstall CyberBrick.exe'

# --- Use the package version from the nuspec for visibility/logging ---
$pkgVersion = $env:ChocolateyPackageVersion
Write-Host "Installing CyberBrick package version $pkgVersion ..."

# Close any running instance (useful for upgrades)
Get-Process CyberBrick -ErrorAction SilentlyContinue | Stop-Process -Force

# Perform silent install
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  softwareName   = 'CyberBrick*'
  fileType       = 'exe'
  url            = $url
  checksum       = $checksum
  checksumType   = $checksumType
  silentArgs     = '/S'
  validExitCodes = @(0)
}
Install-ChocolateyPackage @packageArgs

# Note for SYSTEM installs
if ($env:USERNAME -eq 'SYSTEM') {
  Write-Warning 'Running under SYSTEM: ARP entry skipped (it would be invisible to end users).'
}
