<#
.SYNOPSIS
  Installs a One UI 9 for Galaxy S20 FE (SM-G780G) release zip from Windows.

.DESCRIPTION
  - Downloads Google's official Android platform-tools (adb) if adb is not found.
  - Checks that the connected phone is an SM-G780G (r8q).
  - Verifies the zip against its .sha256 file.
  - Reboots to recovery (OrangeFox) and sideloads the zip.
  This script never formats, wipes or erases anything.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File install.ps1 -Zip .\S20FE-OneUI9-2026.12.07.zip
#>
param(
    [Parameter(Mandatory = $true)][string]$Zip
)

$ErrorActionPreference = 'Stop'
$Here = Split-Path -Parent $MyInvocation.MyCommand.Path
$ToolsDir = Join-Path $Here 'platform-tools'
$PlatformToolsUrl = 'https://dl.google.com/android/repository/platform-tools-latest-windows.zip'

function Say($msg) { Write-Host "==> $msg" -ForegroundColor Cyan }
function Fail($msg) { Write-Host "ERROR: $msg" -ForegroundColor Red; exit 1 }

# 1. adb
$adb = (Get-Command adb -ErrorAction SilentlyContinue).Source
if (-not $adb) {
    $adb = Join-Path $ToolsDir 'adb.exe'
    if (-not (Test-Path $adb)) {
        Say "Downloading Android platform-tools from Google ($PlatformToolsUrl)"
        $tmp = Join-Path $env:TEMP 'platform-tools.zip'
        Invoke-WebRequest -Uri $PlatformToolsUrl -OutFile $tmp -UseBasicParsing
        Expand-Archive -Path $tmp -DestinationPath $Here -Force
        Remove-Item $tmp
    }
}
Say "Using adb: $adb"

# 2. zip + checksum
$Zip = (Resolve-Path $Zip).Path
$shaFile = "$Zip.sha256"
if (-not (Test-Path $shaFile)) { Fail "Checksum file not found: $shaFile (download it from the same release)" }
$expected = ((Get-Content $shaFile -Raw).Trim() -split '\s+')[0].ToLower()
Say "Verifying checksum (this takes a minute for the full ROM)"
$actual = (Get-FileHash -Algorithm SHA256 $Zip).Hash.ToLower()
if ($actual -ne $expected) { Fail "Checksum mismatch. The download is corrupt; download it again." }
Say "Checksum OK"

# 3. device
# Windows PowerShell turns redirected stderr of a program into an error; that must not stop the script
# while the phone is rebooting.
function Adb-Text {
    $ErrorActionPreference = 'SilentlyContinue'
    ((& $adb @args 2>$null) -join '').Trim()
}
function Get-State { Adb-Text get-state }
$state = Get-State
if (-not $state) { Fail "No phone found. Enable USB debugging (Android) or boot into OrangeFox, connect the cable and try again." }
Say "Phone state: $state"

# The 5G models (SM-G781x) are also called r8q, so check the bootloader version, which names the real
# model in Android and in recovery. Nothing can be read in sideload mode.
if ($state -eq 'sideload') { Fail "The phone is already in sideload mode, so its model cannot be checked. Go back to the OrangeFox main screen and run this script again." }
$bootloader = Adb-Text shell getprop ro.boot.bootloader
if ($bootloader -notlike 'G780G*') {
    Fail "This phone reports bootloader '$bootloader'. Only SM-G780G is supported. Do not flash other models."
}
Say "Model OK: SM-G780G ($bootloader)"

# 4. recovery + sideload
if ($state -ne 'recovery') {
    Say "Rebooting to recovery"
    & $adb reboot recovery
    $deadline = (Get-Date).AddMinutes(3)
    do { Start-Sleep 3; $state = Get-State } until ($state -eq 'recovery' -or (Get-Date) -gt $deadline)
    if ($state -ne 'recovery') { Fail "Phone did not come up in recovery. Boot into OrangeFox manually and run this script again." }
}
if ($state -ne 'sideload') {
    Say "Starting ADB sideload mode in OrangeFox"
    Write-Host "    OrangeFox now shows 'Installing OTA...', 'Running OpenRecoveryScript' and 'Starting ADB sideload feature...'."
    Write-Host "    That is normal: it is waiting for the zip from this PC. Do not cancel it and do not reboot the phone."
    & $adb shell twrp sideload | Out-Null
    $deadline = (Get-Date).AddMinutes(1)
    do { Start-Sleep 2; $state = Get-State } until ($state -eq 'sideload' -or (Get-Date) -gt $deadline)
    if ($state -ne 'sideload') {
        # The USB connection often drops while the phone switches to sideload mode.
        Write-Host ""
        Write-Host "Windows does not see the phone in sideload mode (adb state: '$state')." -ForegroundColor Yellow
        Write-Host "Leave the phone on the sideload screen. Unplug the USB cable and plug it in again; if that does not help," -ForegroundColor Yellow
        Write-Host "turn the USB-C plug around or use another USB port. Waiting up to 3 minutes..." -ForegroundColor Yellow
        $deadline = (Get-Date).AddMinutes(3)
        do { Start-Sleep 2; $state = Get-State } until ($state -eq 'sideload' -or (Get-Date) -gt $deadline)
    }
    if ($state -ne 'sideload') {
        Fail ("Could not reach sideload mode. If OrangeFox still shows 'Starting ADB sideload feature...', reinstall the Samsung USB " +
              "driver, reconnect the cable and run 'adb sideload <zip>' yourself. Otherwise open Menu > ADB & Sideload > swipe in " +
              "OrangeFox and run this script again.")
    }
}

Say "Sending $([IO.Path]::GetFileName($Zip))"
Write-Host "    Progress may stop around 47% with 'Total xfer: 1.00x'. That is normal: the phone keeps installing."
& $adb sideload $Zip
if ($LASTEXITCODE -ne 0) { Write-Host "adb ended with code $LASTEXITCODE. Check the OrangeFox screen before you restart the phone." -ForegroundColor Yellow }
Say "Done. Check the OrangeFox screen for 'Install complete', then choose Reboot > System."
