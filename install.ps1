<#
.SYNOPSIS
  Installs a One UI 9 for Galaxy S20 FE (SM-G780G, SM-G781B, SM-G7810 or SM-G781N) release zip from Windows.

.DESCRIPTION
  - Downloads Google's official Android platform-tools (adb) if adb is not found.
  - Checks that the connected phone is an SM-G780G, SM-G781B, SM-G7810 or SM-G781N (r8q).
  - Verifies the zip against its .sha256 file.
  - Reboots to recovery and sideloads the zip. Works the same with Skyward and OrangeFox: both start
    sideload with 'twrp sideload' and use the same USB ids.
  This script never formats, wipes or erases anything.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File install.ps1 -Zip .\S20FE-OneUI9-2026.12.15.zip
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

Write-Host ""
Write-Host "Updating from an earlier release of this ROM: you need nothing else. No Odin, no stock firmware," -ForegroundColor Green
Write-Host "no Format Data, no wipe. Your apps and files are kept. This script never formats or wipes anything." -ForegroundColor Green
Write-Host "A factory reset / Format Data in the recovery (Skyward: Wipe > Factory reset) erases the whole phone; it is only" -ForegroundColor Yellow
Write-Host "for the first install from stock or another ROM. Do not use it to update." -ForegroundColor Yellow
Write-Host ""

# 2. zip + checksum
$Zip = (Resolve-Path -LiteralPath ($Zip.Trim().Trim('"', "'"))).Path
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
if (-not $state) { Fail "No phone found. Enable USB debugging (Android) or boot into the recovery (Skyward or OrangeFox), connect the cable and try again." }
Say "Phone state: $state"

# In sideload mode Skyward and OrangeFox use USB product id D001 (vendor 04E8 or 18D1). Windows binds it with its
# built-in WinUSB driver, not the Samsung driver. Report what Windows sees so a failure can be told apart:
# no device at all (cable, port, USB-C socket) or a device with a driver problem.
function Show-UsbDiagnosis {
    $devs = @(Get-PnpDevice -PresentOnly -ErrorAction SilentlyContinue |
        Where-Object { $_.InstanceId -match 'VID_(04E8|18D1)' })
    if ($devs.Count -eq 0) {
        Write-Host "    Windows does not see the phone on USB at all: check the cable, the USB port and the plug orientation." -ForegroundColor Yellow
        return
    }
    foreach ($d in $devs) { Write-Host ("    USB: {0} | {1} | {2}" -f $d.Status, $d.FriendlyName, $d.InstanceId) }
    $sl = @($devs | Where-Object { $_.InstanceId -match 'PID_D001' })
    if ($sl.Count -eq 0) {
        Write-Host "    The phone is on USB but not in sideload mode (no PID_D001 device)." -ForegroundColor Yellow
    } elseif (@($sl | Where-Object { $_.Status -ne 'OK' }).Count -gt 0) {
        Write-Host "    Windows sees the sideload device but has no working driver for it. In Device Manager, update the" -ForegroundColor Yellow
        Write-Host "    'SAMSUNG_Android' device with the Google USB Driver (or the generic 'WinUSB Device' / 'ADB Interface')." -ForegroundColor Yellow
    } else {
        Write-Host "    Windows sees the sideload device and its driver is OK; restarting the adb server." -ForegroundColor Yellow
        $null = & $adb kill-server 2>$null; $null = & $adb start-server 2>$null
    }
}

# All S20 FE Snapdragon models are called r8q, so check the bootloader version, which names the real
# model in Android and in recovery. Nothing can be read in sideload mode, so there the user confirms it.
# Supported: SM-G780G (4G), SM-G781B (5G, Europe), SM-G7810 (China/Hong Kong), SM-G781N (Korea). US/Canada models are refused.
if ($state -eq 'sideload') {
    Write-Host "The phone is already in sideload mode, so its model cannot be read." -ForegroundColor Yellow
    # Ask for the model name, not "yes": OrangeFox's Format Data also asks for "yes", and an update must never format.
    $answer = (Read-Host "Type the model from the phone's label or Settings > About phone (G780G, G781B, G7810 or G781N)").Trim().ToUpper() -replace '^SM-', ''
    if (@('G780G', 'G781B', 'G7810', 'G781N') -notcontains $answer) { Fail "Not confirmed (only G780G, G781B, G7810 and G781N are supported). Go back to the recovery's main screen and run this script again." }
    Say "Model confirmed by the user: SM-$answer"
} else {
    $bootloader = Adb-Text shell getprop ro.boot.bootloader
    if ($bootloader -like 'G780G*') { $model = 'SM-G780G' }
    elseif ($bootloader -like 'G781B*') { $model = 'SM-G781B' }
    elseif ($bootloader -like 'G7810*') { $model = 'SM-G7810' }
    elseif ($bootloader -like 'G781N*') { $model = 'SM-G781N' }
    else {
        Fail "This phone reports bootloader '$bootloader'. Only SM-G780G, SM-G781B, SM-G7810 and SM-G781N are supported. Do not flash other models."
    }
    Say "Model OK: $model ($bootloader)"
}

# 4. recovery + sideload
if ($state -ne 'recovery' -and $state -ne 'sideload') {
    Say "Rebooting to recovery"
    & $adb reboot recovery
    $deadline = (Get-Date).AddMinutes(3)
    do { Start-Sleep 3; $state = Get-State } until ($state -eq 'recovery' -or (Get-Date) -gt $deadline)
    if ($state -ne 'recovery') { Fail "Phone did not come up in recovery. Boot into the recovery (Skyward or OrangeFox) manually and run this script again." }
}
# Which recovery runs: Skyward has its own command, /system/bin/skyward; OrangeFox and TWRP have 'twrp'
# and no 'skyward'. Only known while the phone is in recovery mode (adb shell is closed in sideload mode).
$recKind = 'unknown'
if ($state -eq 'recovery') {
    $probe = Adb-Text shell 'if [ -x /system/bin/skyward ]; then echo skyward; elif command -v twrp >/dev/null; then echo orangefox; else echo unknown; fi'
    if ($probe -eq 'skyward' -or $probe -eq 'orangefox') { $recKind = $probe }
}
if ($state -ne 'sideload') {
    $recName = switch ($recKind) { 'skyward' { 'Skyward' } 'orangefox' { 'OrangeFox/TWRP' } default { 'the recovery' } }
    Say "Starting ADB sideload mode in $recName"
    # The same command starts sideload in both recoveries. Skyward answers with an exit status: 0 accepted,
    # 2 busy or refused (the reason is printed), 3 no answer. Skyward images older than 2026-12-12 have no
    # 'twrp' command; there the sideload page has to be opened on the phone. Whatever the status, what
    # decides is whether adb then sees the phone in sideload mode.
    $twrpOut = Adb-Text shell 'twrp sideload; echo rc=$?'
    $twrpRc = if ($twrpOut -match 'rc=(\d+)\s*$') { [int]$Matches[1] } else { -1 }
    if ($twrpRc -eq 2) {
        Write-Host ("    The recovery refused sideload: " + ($twrpOut -replace '\s*rc=\d+\s*$', '')) -ForegroundColor Yellow
        Write-Host "    Finish or leave what it is doing on the phone; this script waits for sideload mode." -ForegroundColor Yellow
    } elseif ($twrpRc -eq 127 -or $twrpOut -match 'not found') {
        Write-Host "    This recovery has no 'twrp' command (an older Skyward). On the phone open Install > 'Run adb sideload on the computer';" -ForegroundColor Yellow
        Write-Host "    this script waits for it." -ForegroundColor Yellow
    } elseif ($recKind -eq 'skyward') {
        Write-Host "    Skyward now shows its sideload page. It is waiting for the zip from this PC: do not cancel it."
    } elseif ($recKind -eq 'orangefox') {
        Write-Host "    OrangeFox now shows 'Installing OTA...', 'Running OpenRecoveryScript' and 'Starting ADB sideload feature...'."
        Write-Host "    That is normal: it is waiting for the zip from this PC. Do not cancel it and do not reboot the phone."
    } else {
        Write-Host "    The phone should now wait for the zip from this PC. Do not cancel it."
    }
    $deadline = (Get-Date).AddMinutes(1)
    do { Start-Sleep 2; $state = Get-State } until ($state -eq 'sideload' -or (Get-Date) -gt $deadline)
    if ($state -ne 'sideload') {
        # The USB connection often drops while the phone switches to sideload mode.
        Write-Host ""
        Write-Host "Windows does not see the phone in sideload mode (adb state: '$state')." -ForegroundColor Yellow
        Write-Host "Leave the phone on the sideload screen. Unplug the USB cable and plug it in again; if that does not help," -ForegroundColor Yellow
        Write-Host "turn the USB-C plug around or use another USB port. Waiting up to 3 minutes..." -ForegroundColor Yellow
        Show-UsbDiagnosis
        $deadline = (Get-Date).AddMinutes(3)
        $next = (Get-Date).AddSeconds(30)
        do {
            Start-Sleep 2; $state = Get-State
            if ($state -ne 'sideload' -and (Get-Date) -gt $next) { Show-UsbDiagnosis; $next = (Get-Date).AddSeconds(30) }
        } until ($state -eq 'sideload' -or (Get-Date) -gt $deadline)
    }
    if ($state -ne 'sideload') {
        Show-UsbDiagnosis
        Fail ("Could not reach sideload mode. Leave the recovery on its sideload screen (Skyward: Install > 'Run adb sideload on the computer'; " +
              "OrangeFox: 'Starting ADB sideload feature...') and run this script again once 'adb devices' lists the phone " +
              "as 'sideload'. If it never does, please copy everything this script printed (including the 'USB:' lines) into a GitHub issue.")
    }
}

Say "Sending $([IO.Path]::GetFileName($Zip))"
Write-Host "    Progress may stop around 47% with 'Total xfer: 1.00x'. That is normal: the phone keeps installing."
$sendStart = Get-Date
& $adb sideload $Zip
$rc = $LASTEXITCODE
$sendSeconds = ((Get-Date) - $sendStart).TotalSeconds
$zipBytes = (Get-Item $Zip).Length
# A failed transfer must never end with "Done": the phone could then be restarted with a half-written system.
if ($rc -ne 0) {
    Fail ("The transfer did not finish (adb exit code $rc). Do not restart into the system. Stay in the recovery, " +
          "check its screen for an error, put it back on its sideload screen and run this script again.")
}
# adb can also end with code 0 although almost nothing was sent (for example when the recovery left sideload mode).
# Even over a fast cable a full ROM takes minutes, so a few seconds means the zip did not go through.
if ($zipBytes -gt 1GB -and $sendSeconds -lt 30) {
    Fail ("The transfer ended after $([int]$sendSeconds) seconds, too quickly for a $([math]::Round($zipBytes / 1GB, 1)) GB zip; " +
          "it most likely did not go through. Do not restart into the system. Put the recovery back on its sideload " +
          "screen and run this script again.")
}

# After the transfer OrangeFox often stays on the sideload screen although the install has finished.
# 'adb reboot recovery' from there only returns to the recovery's main screen; it does not start Android.
# Only done when the recovery was identified as OrangeFox/TWRP, where the install has ended once the
# transfer has. Skyward and an unidentified recovery are left alone: the result is read on the phone.
if ($rc -eq 0 -and $recKind -eq 'orangefox') {
    $deadline = (Get-Date).AddSeconds(30)
    do { Start-Sleep 3; $state = Get-State } until ($state -ne 'sideload' -or (Get-Date) -gt $deadline)
    if ($state -eq 'sideload') {
        Say "Install finished; leaving the sideload screen"
        $null = Adb-Text reboot recovery
    }
}
Say "Done. Check on the phone that the install ended without errors (Skyward: the result page; OrangeFox: the end of"
Write-Host "    the install log), then restart into the system (Skyward: Reboot > System; OrangeFox: Reboot > System)."
Write-Host "    The first start can take several minutes. Do not turn the phone off while the Samsung logo is shown."
Write-Host "    If it does not finish, see 'If the first boot does not finish' in the README before doing anything else."
