$ErrorActionPreference = 'Stop'

$url                   = 'https://github.com/bambulab/BambuStudio/releases/download/v02.09.02.65/Bambu_Studio_v02.09.02.65-20261207204539.exe'
$checksum              = 'e93e9c97aa471d32b9695ca2d7e76c9fb20875f8c3df5cc9f707cd6f1df9aa15'
$ChecksumType          = 'sha256'

$packageArgs = @{
  packageName           = $env:ChocolateyPackageName
  softwareName          = 'BambuStudio*'
  fileType              = 'exe'
  silentArgs            = "/S"
  validExitCodes        = @(0)
  url                   = $url
  checksum              = $checksum
  checksumType          = $checksumType
}

Install-ChocolateyPackage @packageArgs
