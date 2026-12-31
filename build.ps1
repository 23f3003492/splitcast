<#
.SYNOPSIS
    Builds Splitcast into build\splitcast.exe. CI and releases run this same script.
.PARAMETER Test
    Run the checks and unit tests first.
.PARAMETER Package
    Also write the release files to dist\.
.PARAMETER MaxKB
    Fail if the app grows past this size.
#>
param([switch]$Test, [switch]$Package, [int]$MaxKB = 275)
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

function Invoke-Blood { & blood @args; if ($LASTEXITCODE) { throw "blood $($args[0]) failed" } }

# A toolchain unpacked into .toolchain wins over an installed one.
$local = Join-Path $PSScriptRoot '.toolchain'
if (Test-Path "$local\blood\bin\blood.exe") { $env:PATH = "$local\blood\bin;$local\llvm\bin;$env:PATH" }
if (Test-Path "$local\llvm\bin\clang.exe") { $env:BLOOD_CC = "$local\llvm\bin\clang.exe" }
# Run on any 64-bit PC, not only ones with AVX2.
$env:BLOOD_CPU = 'x86-64'

New-Item -ItemType Directory -Force build | Out-Null
if ($Test) { Invoke-Blood check; Invoke-Blood lint; Invoke-Blood test }
Invoke-Blood build splitcast.main --opt z --lto full -o build/splitcast.exe

$kb = [math]::Ceiling((Get-Item build\splitcast.exe).Length / 1KB)
"splitcast.exe is $kb KB (limit $MaxKB KB)"
if ($kb -gt $MaxKB) { throw "The app grew past its size limit." }

if ($Package) {
    $version = [regex]::Match((Get-Content package.blood -Raw), 'version: "([^"]+)"').Groups[1].Value
    if (Test-Path dist) { Remove-Item dist -Recurse -Force }
    New-Item -ItemType Directory dist | Out-Null
    Copy-Item build\splitcast.exe dist\splitcast.exe
    Compress-Archive -Path build\splitcast.exe, LICENSE, README.md -DestinationPath "dist\splitcast-$version-windows-x64.zip"
    $sums = Get-ChildItem dist | ForEach-Object { "$((Get-FileHash $_.FullName -Algorithm SHA256).Hash.ToLower())  $($_.Name)" }
    [IO.File]::WriteAllText("$PSScriptRoot\dist\SHA256SUMS.txt", ($sums -join "`n") + "`n")
    Get-ChildItem dist | Select-Object Name, Length | Out-Host
}
