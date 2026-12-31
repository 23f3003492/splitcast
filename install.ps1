<#
.SYNOPSIS
    Installs the latest Splitcast for the current user, with a Start menu shortcut. No admin rights.
.PARAMETER Uninstall
    Removes the app, its shortcut and its settings.
#>
param([switch]$Uninstall)
$ErrorActionPreference = 'Stop'
$repo = '23f3003492/splitcast'
$folder = Join-Path $env:LOCALAPPDATA 'Programs\Splitcast'
$exe = Join-Path $folder 'splitcast.exe'
$shortcut = Join-Path ([Environment]::GetFolderPath('Programs')) 'Splitcast.lnk'

# Close a running copy so its file can be replaced.
function Get-Running { Get-Process splitcast -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq $exe } }
if (Get-Running) {
    Start-Process $exe '--quit' -Wait
    for ($i = 0; $i -lt 25 -and (Get-Running); $i++) { Start-Sleep -Milliseconds 200 }
    Get-Running | Stop-Process -Force
    Start-Sleep -Milliseconds 300
}

if ($Uninstall) {
    Remove-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run' Splitcast -ErrorAction SilentlyContinue
    foreach ($item in $folder, (Join-Path $env:APPDATA 'Splitcast'), $shortcut) {
        if (Test-Path $item) { Remove-Item $item -Recurse -Force }
    }
    'Splitcast is removed.'
    return
}

[Net.ServicePointManager]::SecurityProtocol = 'Tls12'
$base = "https://github.com/$repo/releases/latest/download"
$new = Join-Path $env:TEMP "splitcast-$([guid]::NewGuid()).exe"
Invoke-WebRequest "$base/splitcast.exe" -OutFile $new -UseBasicParsing
$sums = (New-Object Net.WebClient).DownloadString("$base/SHA256SUMS.txt")
$want = [regex]::Match($sums, '(?m)^([0-9a-f]{64})  splitcast\.exe$').Groups[1].Value
if ((Get-FileHash $new -Algorithm SHA256).Hash -ne $want) { Remove-Item $new; throw 'The download does not match its checksum.' }

New-Item -ItemType Directory -Force $folder | Out-Null
Move-Item $new $exe -Force
$link = (New-Object -ComObject WScript.Shell).CreateShortcut($shortcut)
$link.TargetPath = $exe
$link.Description = 'Play this PC''s sound on several headphones at once'
$link.Save()
Start-Process $exe
'Splitcast is installed. Find it in the Start menu.'
