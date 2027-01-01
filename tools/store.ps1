<#
.SYNOPSIS
    Packs build\splitcast.exe for the Microsoft Store, into build\store\. Run .\build.ps1 first.
.DESCRIPTION
    The package is not signed: the Store does that. Copy Name and Publisher from Partner Center,
    under Product management, Product identity. Needs the Windows SDK, Python and Pillow.
.EXAMPLE
    .\tools\store.ps1 -Name 12345Someone.Splitcast -Publisher 'CN=ABCD...' -PublisherName 'Someone'
#>
param([Parameter(Mandatory)][string]$Name, [Parameter(Mandatory)][string]$Publisher, [Parameter(Mandatory)][string]$PublisherName,
    # Exactly the name reserved in Partner Center. The Start menu still says Splitcast.
    [string]$StoreName = 'Splitcast')
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot
$sdk = Get-ChildItem "${env:ProgramFiles(x86)}\Windows Kits\10\bin\*\x64\makeappx.exe" | Sort-Object { [version]$_.Directory.Parent.Name } | Select-Object -Last 1
if (-not $sdk) { throw 'Install the Windows SDK first.' }
function Invoke-Tool([string]$tool) { $out = & (Join-Path $sdk.DirectoryName $tool) @args; if ($LASTEXITCODE) { $out | Out-Host; throw "$tool failed" } }

$version = [regex]::Match((Get-Content "$root\package.blood" -Raw), 'version: "([^"]+)"').Groups[1].Value
# The Store refuses versions that start with 0, so its first number is one higher: 0.5.1 is 1.5.1.0 there.
$parts = $version.Split('.')
$storeVersion = "$([int]$parts[0] + 1).$($parts[1]).$($parts[2]).0"
$store = "$root\build\store"
$files = "$store\files"
if (Test-Path $files) { Remove-Item $files -Recurse -Force }
New-Item -ItemType Directory -Force "$files\images" | Out-Null
Copy-Item "$root\build\splitcast.exe", "$root\LICENSE" $files
& python "$PSScriptRoot\store_images.py" "$files\images"
if ($LASTEXITCODE) { throw 'The images could not be made.' }

$safe = { param($s) [Security.SecurityElement]::Escape($s) }
$manifest = @"
<?xml version="1.0" encoding="utf-8"?>
<Package xmlns="http://schemas.microsoft.com/appx/manifest/foundation/windows10"
  xmlns:uap="http://schemas.microsoft.com/appx/manifest/uap/windows10"
  xmlns:uap10="http://schemas.microsoft.com/appx/manifest/uap/windows10/10"
  xmlns:desktop="http://schemas.microsoft.com/appx/manifest/desktop/windows10"
  xmlns:rescap="http://schemas.microsoft.com/appx/manifest/foundation/windows10/restrictedcapabilities"
  IgnorableNamespaces="uap uap10 desktop rescap">
  <Identity Name="$(& $safe $Name)" Publisher="$(& $safe $Publisher)" Version="$storeVersion" ProcessorArchitecture="x64" />
  <Properties>
    <DisplayName>$(& $safe $StoreName)</DisplayName>
    <PublisherDisplayName>$(& $safe $PublisherName)</PublisherDisplayName>
    <Logo>images\StoreLogo.png</Logo>
  </Properties>
  <Dependencies>
    <TargetDeviceFamily Name="Windows.Desktop" MinVersion="10.0.17763.0" MaxVersionTested="10.0.26100.0" />
  </Dependencies>
  <Resources><Resource Language="en-us" /></Resources>
  <Applications>
    <Application Id="Splitcast" Executable="splitcast.exe" EntryPoint="Windows.FullTrustApplication">
      <uap:VisualElements DisplayName="Splitcast" Description="Plays your PC's sound on up to 8 headphones and speakers at once." BackgroundColor="transparent"
        Square150x150Logo="images\Square150x150Logo.png" Square44x44Logo="images\Square44x44Logo.png">
        <uap:DefaultTile Wide310x150Logo="images\Wide310x150Logo.png" />
      </uap:VisualElements>
      <Extensions>
        <!-- Off until someone turns it on in Windows Settings. The app reads this by its TaskId. -->
        <desktop:Extension Category="windows.startupTask" Executable="splitcast.exe" EntryPoint="Windows.FullTrustApplication" uap10:Parameters="--tray">
          <desktop:StartupTask TaskId="Splitcast" Enabled="false" DisplayName="Splitcast" />
        </desktop:Extension>
      </Extensions>
    </Application>
  </Applications>
  <Capabilities><rescap:Capability Name="runFullTrust" /></Capabilities>
</Package>
"@
[IO.File]::WriteAllText("$files\AppxManifest.xml", $manifest)
# An index of the images, so Windows can pick the sharpest one.
Invoke-Tool makepri.exe createconfig /cf "$store\pri.xml" /dq en-US /o
Invoke-Tool makepri.exe new /pr $files /cf "$store\pri.xml" /of "$files\resources.pri" /mn "$files\AppxManifest.xml" /o
$package = "$store\splitcast-$version-store.msix"
Invoke-Tool makeappx.exe pack /d $files /p $package /o
"$package is $([math]::Ceiling((Get-Item $package).Length / 1KB)) KB"
