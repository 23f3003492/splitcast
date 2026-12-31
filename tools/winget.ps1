<#
.SYNOPSIS
    Writes the winget package files for a published release into build\winget, and checks them.
.EXAMPLE
    .\tools\winget.ps1 0.5.0
#>
param([Parameter(Mandatory)][ValidatePattern('^\d+\.\d+\.\d+$')][string]$Version)
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = 'Tls12'
$id = 'Splitcast.Splitcast'
$repo = 'https://github.com/23f3003492/splitcast'
$release = Invoke-RestMethod "https://api.github.com/repos/23f3003492/splitcast/releases/tags/v$Version"
$exe = $release.assets | Where-Object name -eq 'splitcast.exe'
$hash = ($exe.digest -replace '^sha256:').ToUpper()
if ($hash.Length -ne 64) { throw 'The release has no checksum for splitcast.exe.' }

$folder = Join-Path (Split-Path $PSScriptRoot) "build\winget\manifests\s\Splitcast\Splitcast\$Version"
New-Item -ItemType Directory -Force $folder | Out-Null
function Write-Manifest([string]$name, [string]$kind, [string]$body) {
    $text = "# yaml-language-server: `$schema=https://aka.ms/winget-manifest.$kind.1.10.0.schema.json`n`nPackageIdentifier: $id`nPackageVersion: $Version`n$body`nManifestType: $kind`nManifestVersion: 1.10.0`n"
    [IO.File]::WriteAllText((Join-Path $folder $name), $text.Replace("`r`n", "`n"))
}

Write-Manifest "$id.yaml" version 'DefaultLocale: en-US'
Write-Manifest "$id.installer.yaml" installer @"
Platform:
- Windows.Desktop
MinimumOSVersion: 10.0.14393.0
InstallerType: portable
Commands:
- splitcast
ReleaseDate: $(([datetime]$release.published_at).ToString('yyyy-MM-dd'))
Installers:
- Architecture: x64
  InstallerUrl: $repo/releases/download/v$Version/splitcast.exe
  InstallerSha256: $hash
"@
Write-Manifest "$id.locale.en-US.yaml" defaultLocale @"
PackageLocale: en-US
Publisher: Splitcast contributors
PublisherUrl: $repo
PublisherSupportUrl: $repo/issues
PackageName: Splitcast
PackageUrl: $repo
License: MIT
LicenseUrl: $repo/blob/main/LICENSE
ShortDescription: Plays your PC's sound on up to 8 headphones and speakers at once.
Moniker: splitcast
Tags:
- audio
- bluetooth
- headphones
- sound
- speakers
ReleaseNotesUrl: $repo/releases/tag/v$Version
"@
winget validate --manifest $folder --disable-interactivity
if ($LASTEXITCODE) { throw 'winget found a problem.' }
$folder
