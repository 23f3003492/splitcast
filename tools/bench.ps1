<#
.SYNOPSIS
    Measures the size, memory and CPU use of running apps, to compare Splitcast with others.
.EXAMPLE
    .\tools\bench.ps1 splitcast, WaveSync, voicemeeterpro
#>
param([Parameter(Mandatory)][string[]]$Name, [int]$Seconds = 20)
$before = @{}
$found = foreach ($n in $Name) {
    $p = @(Get-Process $n -ErrorAction SilentlyContinue)
    if (-not $p) { Write-Warning "$n is not running"; continue }
    $before[$n] = ($p | Measure-Object CPU -Sum).Sum * 1000
    $n
}
$clock = [Diagnostics.Stopwatch]::StartNew()
Start-Sleep $Seconds
$elapsed = $clock.Elapsed.TotalMilliseconds
$found | ForEach-Object {
    $p = @(Get-Process $_)
    $used = ($p | Measure-Object CPU -Sum).Sum * 1000 - $before[$_]
    [pscustomobject]@{
        App               = $_
        'Exe KB'          = [math]::Round((Get-Item $p[0].Path).Length / 1KB)
        'Private MB'      = [math]::Round(($p | Measure-Object PrivateMemorySize64 -Sum).Sum / 1MB, 1)
        'Working set MB'  = [math]::Round(($p | Measure-Object WorkingSet64 -Sum).Sum / 1MB, 1)
        'CPU % of a core' = [math]::Round($used / $elapsed * 100, 2)
    }
} | Format-Table -AutoSize
