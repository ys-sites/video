<#
  iPhone -> Windows wired video import (USB cable, no iCloud, no internet).

  Usage (from PowerShell):
    powershell -ExecutionPolicy Bypass -File tools\iphone_import.ps1
    powershell -ExecutionPolicy Bypass -File tools\iphone_import.ps1 -Destination "D:\iPhone" -IncludePhotos
    powershell -ExecutionPolicy Bypass -File tools\iphone_import.ps1 -Month 202611      # one month only
    powershell -ExecutionPolicy Bypass -File tools\iphone_import.ps1 -ListOnly          # just count, copy nothing

  Before running: plug in the cable, UNLOCK the iPhone and keep it unlocked,
  tap "Trust" / "Allow" if asked.

  Files already in the destination with the same size are skipped, so you can
  re-run it any time to copy only new videos. Files on the phone are never
  deleted or changed.
#>
param(
    [string]$Destination = (Join-Path ([Environment]::GetFolderPath('MyVideos')) 'iPhone Import'),
    [switch]$IncludePhotos,
    [string]$Month = '',
    [switch]$ListOnly,
    [int]$TimeoutMinutesPerFile = 30
)

$ErrorActionPreference = 'Stop'
$videoExt = @('.mov', '.mp4', '.m4v', '.hevc', '.3gp')
$photoExt = @('.heic', '.jpg', '.jpeg', '.png', '.dng', '.gif', '.aae')
$wanted = if ($IncludePhotos) { $videoExt + $photoExt } else { $videoExt }

function Get-FileName($item) {
    $n = $null
    try { $n = $item.ExtendedProperty('System.FileName') } catch {}
    if ([string]::IsNullOrWhiteSpace($n)) { $n = $item.Name }
    return $n
}

$shell = New-Object -ComObject Shell.Application
$phone = $null
foreach ($d in $shell.Namespace(17).Items()) {
    if ($d.Name -match 'iPhone|iPad|Apple') { $phone = $d; break }
}
if (-not $phone) {
    Write-Host "No iPhone found. Plug in the cable, unlock the phone, tap Trust/Allow, then run again." -ForegroundColor Red
    exit 1
}

$storage = $null
foreach ($s in $phone.GetFolder.Items()) { $storage = $s; break }
if (-not $storage) {
    Write-Host "iPhone found but storage is hidden. Unlock the phone (stay on the home screen) and run again." -ForegroundColor Red
    exit 1
}

$months = @()
foreach ($m in $storage.GetFolder.Items()) {
    if ($Month -and $m.Name -notlike "$Month*") { continue }
    $months += $m
}
if ($months.Count -eq 0) {
    Write-Host "Internal Storage looks empty. Unlock the phone, unplug/replug, tap Allow, then run again." -ForegroundColor Red
    exit 1
}

New-Item -ItemType Directory -Force -Path $Destination | Out-Null
Write-Host "Phone: $($phone.Name)   Destination: $Destination" -ForegroundColor Cyan

$copied = 0; $skipped = 0; $failed = 0; $found = 0
foreach ($m in ($months | Sort-Object Name)) {
    $targetDir = Join-Path $Destination $m.Name
    foreach ($item in $m.GetFolder.Items()) {
        if ($item.IsFolder) { continue }
        $name = Get-FileName $item
        $ext = [IO.Path]::GetExtension($name).ToLower()
        if ($wanted -notcontains $ext) { continue }
        $found++
        $size = [int64]$item.Size
        $target = Join-Path $targetDir $name

        if ((Test-Path -LiteralPath $target) -and ((Get-Item -LiteralPath $target).Length -eq $size)) {
            $skipped++; continue
        }
        if ($ListOnly) {
            Write-Host ("  {0}\{1}  ({2:N1} MB)" -f $m.Name, $name, ($size / 1MB)); continue
        }

        New-Item -ItemType Directory -Force -Path $targetDir | Out-Null
        Write-Host ("Copying {0}\{1}  ({2:N1} MB) ..." -f $m.Name, $name, ($size / 1MB)) -NoNewline
        $shell.Namespace($targetDir).CopyHere($item, 4 + 16 + 1024)

        # MTP copies are asynchronous: wait until the file is complete.
        $deadline = (Get-Date).AddMinutes($TimeoutMinutesPerFile)
        $ok = $false
        while ((Get-Date) -lt $deadline) {
            Start-Sleep -Milliseconds 500
            if (Test-Path -LiteralPath $target) {
                $len = (Get-Item -LiteralPath $target).Length
                if ($size -gt 0 -and $len -ge $size) { $ok = $true; break }
                if ($size -le 0 -and $len -gt 0) {
                    Start-Sleep -Seconds 2
                    if ((Get-Item -LiteralPath $target).Length -eq $len) { $ok = $true; break }
                }
            }
        }
        if ($ok) { $copied++; Write-Host " done" -ForegroundColor Green }
        else { $failed++; Write-Host " FAILED (phone locked or cable disconnected?)" -ForegroundColor Red }
    }
}

Write-Host ""
if ($ListOnly) {
    Write-Host "Found $found matching files; $skipped already copied, $($found - $skipped) still to copy." -ForegroundColor Cyan
} else {
    Write-Host "Done. Copied: $copied   Already there: $skipped   Failed: $failed" -ForegroundColor Cyan
    Write-Host "Files are in: $Destination"
    if ($failed -gt 0) { Write-Host "Re-run the script to retry failed files (finished ones are skipped)." -ForegroundColor Yellow }
}
