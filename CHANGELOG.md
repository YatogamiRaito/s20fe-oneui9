# Changelog

Every release of Raito ROM for the Galaxy S20 FE, newest first. Downloads and checksums are on the [Releases](../../releases) page.
Updating from any earlier release keeps your data: see [Updating](README.md#already-on-this-rom-updating).
Why the ROM changes the stock firmware at all: [CHANGES.md](CHANGES.md). Türkçe: [CHANGELOG.tr.md](CHANGELOG.tr.md).

## 1.0.3

_30 December 2026 · kernel [`bb6375542848`](https://github.com/YatogamiRaito/s20fe-kernel/commit/bb6375542848)_

From 1.0.1 it comes as a small update (165 MB) in the Raito Kernel app, with Skyward, OrangeFox or TWRP as the recovery. From any other release install the whole ROM zip.
Your data stays either way. There was no public 1.0.2.

### Changes in 1.0.3
- **microSD card:** Fixed restarts with a card in the phone, which 1.0.0 and 1.0.1 have (kernel [#5](https://github.com/YatogamiRaito/s20fe-kernel/pull/5), reported and fixed by [panehesy](https://github.com/panehesy))
- **Updates:** Small ROM updates now also install with OrangeFox and TWRP, straight from 1.0.1; the Raito Kernel app shows which recovery you have and whether it can install them (app 2.6.0)
- **Lock screen:** Notification icons are dark on a light wallpaper again; with the "Icons" style they stayed white
- **Quick settings:** On a warm phone the panel opens without the thermal speed limit, for a few seconds at a time and up to 45 °C
- **Audio eraser:** Fixed crashes of Gallery, Samsung Video and Voice Recorder while playing; the feature now works
- **Gallery widget:** Fixed its settings, which closed themselves when Android had stopped the widget in the background
- **Startup:** Fixed the freeze after the start on more phones with a secure element that is not from NXP
- **Startup:** A kernel that hangs in its first three minutes restarts into the recovery instead of staying dark
- **Startup:** A crash shortly after a good start no longer sends the phone to the recovery
- **Camera:** 3x lens in Pro, Pro Video and Portrait, 4K at up to 120 fps (main camera), and 1080p at 120 and 240 fps ([#9](https://github.com/YatogamiRaito/s20fe-oneui9/pull/9) by [gagzr](https://github.com/gagzr))
- **Camera:** The lens no longer clicks when Expert RAW changes between 1x and 3x ([kernel #3](https://github.com/YatogamiRaito/s20fe-kernel/pull/3) by [gagzr](https://github.com/gagzr))
- **BakaSU:** A module zip picked through another file manager app now installs; before, BakaSU was refused access to the file
- **App lock:** Samsung's App lock is in Settings → Advanced features; Samsung shows it on Chinese models only
- **Smart View:** The connection dropped on TVs that are not Samsung when the phone rotated or "Full screen on connected device" was chosen
- **Settings:** Search finds a setting by what you mean, not only by its name (German, English, Spanish, French, Italian, Japanese, Korean, Portuguese, Chinese)
- **Display:** Motion smoothness offers 60 and 120 Hz, as on the stock S20 FE. The adaptive mode is gone; it made dark screens flicker
- **Kernel:** More than 150 fixes from newer Linux, among them old data read back from a zeroed part of a disk
- **Root:** NoMount 2.4.1
- **Install:** The ROM zip stops, before writing anything, when Verified Boot is still on

**From 1.0.0 and 1.0.1:**

### Added
- **Updates:** Small ROM updates in the Raito Kernel app: only what changed is downloaded
- **Camera:** Ready for Expert RAW; the app itself is not included ([#8](https://github.com/YatogamiRaito/s20fe-oneui9/pull/8) by [gagzr](https://github.com/gagzr))
- **Calls:** Live Caption during calls
- **Games:** Pause USB Power Delivery while playing
- **Battery:** Adaptive and Maximum protection, with a limit between 80 and 95%
- **Wi-Fi:** Target Wake Time, on routers that support it

### Changed
- **Kernel:** Newer core, up to Linux 5.15 (9,349 upstream commits)
- **Apps:** System apps come compiled, so the first days after an update are not slow
- **One UI:** Smoother notification panel and home screen
- **Memory:** Phones with 8 GB may keep more unused apps open
- **Root:** Stronger app hiding; the root manager is always hidden from ordinary apps
- **USB:** Ethernet adapters with a Realtek chip use the driver of upstream Linux
- **Display:** The "Vulkan renderer" switch is gone; it gave some videos wrong colours

### Fixed
- **Kernel:** Restart loop of 1.0.0 on phones with an A96T3X6 grip sensor ([3b4c4de95e](https://github.com/YatogamiRaito/s20fe-kernel/commit/3b4c4de95ede); [#10](https://github.com/YatogamiRaito/s20fe-oneui9/issues/10) reported by [Talesz](https://github.com/Talesz), [kernel #4](https://github.com/YatogamiRaito/s20fe-kernel/pull/4) by [gagzr](https://github.com/gagzr))
- **Charging:** Slow charging while the screen is on
- **Video:** HDR videos on YouTube and Facebook made the whole screen jump in brightness
- **Gallery:** The private album did not work
- **Weather:** The animated character stood still
- **Notifications:** White circle behind the icons of downloads, warnings and sync
- **Fingerprint:** Its service could restart the phone before files were saved
- **Always On Display:** With it on, apps were never compiled again after an update
- **Camera:** The beauty settings were missing

#### SM-G780G specific
- **Grip sensor:** Turning it off held up the brightness, the lock screen and starting apps for 2 to 4 seconds

### Known
- **Not tried yet:** Small updates with TWRP (OrangeFox R12.0_3 went well on an SM-G780G); Smart View on a TV that lost the connection; Audio eraser, the widget and the start on an SM-G781B; this build on a phone with the A96T3X6 sensor; the charging fix with a fast charger. Please report how it goes

## 1.0.1

_29 December 2026 · kernel [`3b4c4de95ede`](https://github.com/YatogamiRaito/s20fe-kernel/commit/3b4c4de95ede)_

Install it with the whole ROM zip, also over 1.0.0; your data stays.

### Changes in 1.0.1
- **Kernel:** Fixed the restart loop of 1.0.0 on phones with an A96T3X6 grip sensor ([3b4c4de95e](https://github.com/YatogamiRaito/s20fe-kernel/commit/3b4c4de95ede); [#10](https://github.com/YatogamiRaito/s20fe-oneui9/issues/10) reported by [Talesz](https://github.com/Talesz), [kernel #4](https://github.com/YatogamiRaito/s20fe-kernel/pull/4) by [gagzr](https://github.com/gagzr))
- **Recovery:** Skyward has the same kernel fix now; the Skyward of 1.0.0 restarted about 21 seconds after every start on those phones
- **Charging:** Fixed slow charging while the screen is on

**From 1.0.0:**

### Added
- **Updates:** Small ROM updates in the Raito Kernel app: only what changed is downloaded. Needs the Skyward recovery of this release
- **Camera:** Ready for Expert RAW; the app itself is not included ([#8](https://github.com/YatogamiRaito/s20fe-oneui9/pull/8) by [gagzr](https://github.com/gagzr))
- **Calls:** Live Caption during calls
- **Games:** Pause USB Power Delivery while playing
- **Battery:** Adaptive and Maximum protection, with a limit between 80 and 95%
- **Wi-Fi:** Target Wake Time, on routers that support it

### Changed
- **Kernel:** Newer core, up to Linux 5.15 (9,349 upstream commits)
- **Apps:** System apps come compiled, so the first days after an update are not slow
- **One UI:** Smoother notification panel and home screen
- **Memory:** Phones with 8 GB may keep more unused apps open
- **Root:** Stronger app hiding; the root manager is always hidden from ordinary apps
- **USB:** Ethernet adapters with a Realtek chip use the driver of upstream Linux
- **Display:** The "Vulkan renderer" switch is gone; it gave some videos wrong colours

### Fixed
- **Video:** HDR videos on YouTube and Facebook made the whole screen jump in brightness
- **Gallery:** The private album did not work
- **Weather:** The animated character stood still
- **Notifications:** White circle behind the icons of downloads, warnings and sync
- **Fingerprint:** Its service could restart the phone before files were saved
- **Always On Display:** With it on, apps were never compiled again after an update
- **Camera:** The beauty settings were missing

#### SM-G780G specific
- **Grip sensor:** Turning it off held up the brightness, the lock screen and starting apps for 2 to 4 seconds

#### SM-G781B specific
- **Secure element:** Phones with a Thales chip froze after the start. Not confirmed on such a phone yet

### Known
- **Expert RAW:** The lens clicks when changing between 1x and 3x
- **Not tried yet:** This build on a phone with the A96T3X6 sensor, and the charging fix with a fast charger. Please report how it goes

## 1.0.0

_28 December 2026 · kernel [`9881966d54ad`](https://github.com/YatogamiRaito/s20fe-kernel/commit/9881966d54ad)_

> **Withdrawn:** phones with an A96T3X6 grip sensor restart again and again ([#10](https://github.com/YatogamiRaito/s20fe-oneui9/issues/10)). Use 1.0.1.

### Added
- **Updates:** Small ROM updates in the Raito Kernel app: only what changed is downloaded. Needs the Skyward recovery of this release
- **Camera:** Ready for Expert RAW; the app itself is not included ([#8](https://github.com/YatogamiRaito/s20fe-oneui9/pull/8) by [gagzr](https://github.com/gagzr))
- **Calls:** Live Caption during calls
- **Games:** Pause USB Power Delivery while playing
- **Battery:** Adaptive and Maximum protection, with a limit between 80 and 95%
- **Wi-Fi:** Target Wake Time, on routers that support it

### Changed
- **Kernel:** Newer core, up to Linux 5.15 (9,349 upstream commits)
- **Apps:** System apps come compiled, so the first days after an update are not slow
- **One UI:** Smoother notification panel and home screen
- **Memory:** Phones with 8 GB may keep more unused apps open
- **Root:** Stronger app hiding; the root manager is always hidden from ordinary apps
- **USB:** Ethernet adapters with a Realtek chip use the driver of upstream Linux
- **Display:** The "Vulkan renderer" switch is gone; it gave some videos wrong colours

### Fixed
- **Video:** HDR videos on YouTube and Facebook made the whole screen jump in brightness
- **Gallery:** The private album did not work
- **Weather:** The animated character stood still
- **Notifications:** White circle behind the icons of downloads, warnings and sync
- **Fingerprint:** Its service could restart the phone before files were saved
- **Always On Display:** With it on, apps were never compiled again after an update
- **Camera:** The beauty settings were missing

#### SM-G780G specific
- **Grip sensor:** Turning it off held up the brightness, the lock screen and starting apps for 2 to 4 seconds

#### SM-G781B specific
- **Secure element:** Phones with a Thales chip froze after the start. Not confirmed on such a phone yet

## 2026.12.23-2

_23 December 2026 · kernel [`cdf3a55c5dc7`](https://github.com/YatogamiRaito/s20fe-kernel/commit/cdf3a55c5dc7)_

A small update of 2026.12.23, for all four models.

### Fixed
- **Wallpapers:** the picker showed only one wallpaper of each kind (one picture, one video, one interactive). All 44 are listed now: 32 of the Galaxy S20 FE,
  S24 Ultra and S26 Ultra, and the 12 of the S23.
- **Interactive wallpapers:** the ten added ones did not play and had a broken preview.
- **Face recognition:** the camera could fail to start when the memory was fragmented (Rust Binder).
- **Kernel memory leak** in the protected camera buffers that face recognition uses.

## 2026.12.23

_23 December 2026 · kernel [`212d688391bb`](https://github.com/YatogamiRaito/s20fe-kernel/commit/212d688391bb)_

> **Root users:** the kernel and the BakaSU app change together. On the first start after the update the root modules stay off: open BakaSU once,
> then restart the phone.

### Added
- **SM-G7810 (China/Hong Kong) and SM-G781N (Korea):** the ROM, the kernel and Skyward accept these two 5G models. Each uses its own audio, camera and IPA
  files, and the kernel has the touchscreen driver of the SM-G781N. They have not been tested on a phone by us.
- **BakaSU v1.0.0** (UAPI 7), the root manager and its kernel part. Newer Zygisk Next builds ask for it.
- **Wallpapers of the Galaxy S20 FE, S24 Ultra and S26 Ultra** next to the S23's own, the interactive ones included. The default wallpaper does not change.
- **Raito Kernel 2.4.0:** a new design; a problem report you can record and share, with personal data removed; a daily check that notifies you about new
  versions; return to the previous kernel; and a change of the recovery between Skyward and OrangeFox.
- **Skyward and the Windows installer are attached to this release**, so everything needed is in one place.

### Changed
- **The installer is now an app:** `raito-kernel-uploader.exe` replaces `install.ps1`. It guides you through the first installation and speaks 17 languages.
- **Status bar:** the clock, network speed, battery and notification icons are 15% larger.
- **Newer kernel core, from Linux up to 5.15:** RCU, timers, locking, interrupts and signals (578 upstream commits), and the block, SCSI and UFS storage
  layers (351 upstream commits).
- **Removed apps:** Samsung's analytics agents (DeviceQualityAgent, DiagMonAgent, SOAgent: earlier releases missed them), the Knox analytics uploader, ad
  consent, Amazon App Manager, OMC Agent (carrier app installer), the Samsung Kids installer, AR Emoji and Sticker Center, and two test apps.

### Fixed
- **The phone could freeze for up to a minute** under heavy storage load, also while starting. A processor core was caught in an endless loop in the
  storage queue. The 2026.12.18 kernel has this bug.
- **Photo Remaster:** small pictures came out black or the app crashed.
- **"Hi Bixby":** turning it on crashed the audio processor again and again, with no sound while it restarted.
- **SM-G781B, secure element:** its service never started, and apps that waited for it stopped responding. Samsung's secure element agent of the stock
  firmware is included on the 5G models.
- **40 fixes** for memory-safety and data bugs in F2FS, zram, FUSE, ALSA, USB, HID, SCSI and AIO.
- **USB Ethernet adapters and game controllers:** the driver settings of the stock kernel are back.

## 2026.12.18

_18 December 2026 · kernel [`9ec7ac88ce7a`](https://github.com/YatogamiRaito/s20fe-kernel/commit/9ec7ac88ce7a)_

### Added
- **NoMount in the kernel** ([maxsteeel/nomount](https://github.com/maxsteeel/nomount), up to its current development
  branch): the kernel redirects module files to their place instead of mounting them, so no extra mounts are left for apps to
  find. It is used by the NoMount module of the same project (a BakaSU metamodule); without that module nothing changes.
  Brought to this kernel by Shiroyura in pull request #2. Thank you!
- **Samsung Camera 17.0** (17.0.00.43), the camera of the One UI 9 firmware this ROM is built from (16.x before). Fitted to
  this phone: pictures name the S20 FE in their EXIF data, 0.5x pictures get lens distortion correction from the S20 FE's own
  libraries (the S23 engine runs only on the S23's GPU), motion photos, the gallery button and the 12M / high resolution
  button work as on stock.

### Changed
- **Apps of the One UI 9 firmware instead of older copies:** Game Booster 9.0 (Game Booster+ works), wallpapers 2.8 with
  wallpaper pack 17, media search 9.0, the full Link to Windows app (a stub before) and the Settings search of One UI 9.
- **Rust Binder only:** the C Binder driver, kept until now as a fallback, is removed from the kernel. Android's IPC runs on
  the Rust Binder driver, as it already did by default.

### Fixed
- **Portrait mode** on the front and the rear camera.
- **Face recognition setup:** the camera preview while registering a face stayed black.

## 2026.12.15

_15 December 2026 · kernel [`83f57f4d1a94`](https://github.com/YatogamiRaito/s20fe-kernel/commit/83f57f4d1a94)_

### Added
- **SuSFS 2.4.0 in the kernel.** With BakaSU it can hide root, the BakaSU mounts and changed files from the apps
  you choose. Nothing changes until you install the SuSFS module ([susfs4ksu](https://gitlab.com/simonpunk/susfs4ksu)
  `gki-android12-5.10`, v2.4.0, attached to the release); other SuSFS versions do not match this kernel. Based on pull
  request #1 by [Neko-k8](https://github.com/Neko-k8) (commits by Shiroyura, authorship kept).
- **Kernel parts SuSFS hooks into, brought up to newer Linux:** reading folders (5.8), finding files by path (5.12),
  starting programs (5.9) and file information with mount IDs (`statx`, up to 6.8). Programs whose `#!` line is longer
  than 127 characters now start.
- **Galaxy S20 FE 5G (SM-G781B) support.** One ROM and one kernel for both models. On the SM-G781B the ROM uses that model's
  NFC chip (Samsung), sound tuning, camera tuning and IPA firmware, and the kernel includes its NFC and secure-element drivers.
  Other SM-G781 variants (U, W, N, …) were not compared and are refused by the installer.
- **Performance profile** in the Raito Kernel app: **Cool** (default) or **Aggressive**, where the CPU stays at full
  speed up to 42 °C and then steps down (2.27 GHz, 1.75 GHz at 45 °C, 1.52 GHz at 47 °C). Changing it restarts the phone.
- **GPU: 750 MHz top level** above Qualcomm's 670 MHz on chips whose stock maximum is 587 or 670 MHz, at the stock top voltage
  level (no undervolting). Weaker chips (525 MHz maximum) are unchanged.

### Changed
- **Smoother when warm:** between 38 and 45 °C the CPU limit is 2.17 GHz instead of 1.75 GHz and the GPU limit 490 MHz instead
  of 441 MHz (heavy-load apps: 400 instead of 305 MHz); per-app limits start at 40 °C instead of 38 °C.
- **ARMv8.2 for apps already installed:** once after updating, apps are recompiled for the CPU's features the next time the
  phone charges with the screen off (2026.12.13 switched only newly compiled code).
- **Blur effects are off by default** (turn them on in UN1CA Settings).
- **Raito Kernel app 2.1.9:** system check and health check cards; the model is read from the bootloader (an SM-G781B is
  shown as one); kernel updates for both models; 16 more languages; the test channel switch is hidden (long-press the logo)
  and asks for confirmation.
- **64-bit CAS service** instead of the vendor's 32-bit one (AOSP AIDL CAS).
- **Recovery: Skyward replaces OrangeFox.** The release ships [Skyward](https://github.com/YatogamiRaito/skyward) (a Rust recovery,
  AGPL-3.0) for the first install, including the factory reset (Wipe → Factory reset → Keep nothing); it boots this release's
  kernel, sideloads over USB or Wi-Fi and keeps the EFS/IMEI, bootloader and modem partitions read-only while it runs. Its factory
  reset is new on this phone and was not run on an S20 FE before this release. Already on OrangeFox or TWRP: no need to switch, updates work the same.
- **Installer:** stops with an error instead of saying "Done" when the transfer fails; works the same with the Skyward and OrangeFox recoveries; says on start that updating needs no Odin, stock firmware or Format Data; the sideload-screen confirmation asks
  for the model name instead of "YES".

### Fixed
- **Raito Kernel app could not update itself** (2.1.2–2.1.5): the install failed after the download.
- **UN1CA Settings closed** instead of asking to restart when a switch that needs a restart (Vulkan renderer, blur, …) was used.

## 2026.12.13

_13 December 2026 · kernel [`59a10e2721a7`](https://github.com/YatogamiRaito/s20fe-kernel/commit/59a10e2721a7)_

### Changed
- **Root: BakaSU replaces KernelSU Next.** [BakaSU](https://github.com/ReSukiSU/ReSukiSU) (formerly ReSukiSU) is an actively
  developed KernelSU fork; its manager app comes preinstalled. Root permissions granted in 2026.12.12 are kept and installed
  modules stay; not every module has been tested with BakaSU, so reinstall one from BakaSU if it misbehaves.
- **ARMv8.2:** Android's app runtime compiles for the S20 FE's CPU features (CRC32, LSE atomics, FP16, dot product) instead of
  a plain ARMv8.0 target. The system framework switches on the first boot; apps switch as they are updated or optimised.
- **Kernel:** CRC32/CRC32C checksums (f2fs, ext4, EROFS) use the CPU's CRC32 instructions (backported from Linux 4.20); the
  kernel's C and Rust code is built for the SM8250 CPU; the Rust binder uses LSE atomics.
- **Kernel:** the log buffer is 4 MiB, so the kernel log keeps the whole boot.
- **Raito Kernel app** (formerly "Kernel updates"): new look with download progress and clearer messages, an About page, and
  safer kernel installs (old downloads are cleared first; the recovery checks that it installs exactly the package the app chose).
- **Installer and first-boot page** show the ROM's name and where to get support.

### Fixed
- **Root did not work in 2026.12.12:** the kernel did not accept the bundled KernelSU Next manager, so root could not be
  granted to apps.

## 2026.12.12

_12 December 2026 · kernel [`b524c89a7c9c`](https://github.com/YatogamiRaito/s20fe-kernel/commit/b524c89a7c9c)_

### Added
- **Root with KernelSU Next**, built into the kernel, manager preinstalled, off until you grant it.
- **Kernel updates app:** kernel-only updates can be installed from the app, without flashing the whole ROM.
- **Now Brief and Smart suggestions** from the Galaxy S26.
- **Camera:** UN1CA settings → Extra settings → "Always apply HDR to photos" (the stock S20 FE option).
- **Camera Assistant:** auto lens switching can be turned off, which keeps the telephoto lens at 3x.

### Changed
- **Camera:** the front camera's 32 MP toggle is shown only in 3:4, where it changes the picture size.
- **Kernel:** more of the block layer brought forward (block, blk-mq, loop, device mapper, SCSI), plus seccomp and zram updates.
- **Installer:** the ROM refuses to install on models other than the SM-G780G.

## 2026.12.09-2

_9 December 2026 · kernel [`d4f3e5d1e72c`](https://github.com/YatogamiRaito/s20fe-kernel/commit/d4f3e5d1e72c)_

### Changed
- **Kernel:** a large part of the block layer, SCSI, device mapper and UFS brought forward; EROFS at v5.15.
- **6 GB models** use the stock S20 FE memory limits (8 GB phones are unchanged).
- **Installer:** if Windows does not see the phone on the sideload screen, `install.ps1` shows what Windows sees and what to do,
  can continue from that screen, and leaves it by itself when the install is done.
- **Night photos** use the S20 FE night processing again.

### Fixed
- **Smart View and wireless DeX** showed a gray picture.
- **Document scanning in Samsung Notes** crashed; pages are now found automatically and flattened.
- **Night mode in third-party camera apps** (e.g. Instagram) restarted the phone in the dark, on the front or rear camera. These
  apps now get a single-frame night photo; the Samsung Camera app is not affected.
- **Kernel:** rare panic while shutting down (the modem connection is now torn down safely).

### Security
- **Kernel:** Qualcomm fixes for the GPU driver's ioctl size check and buffer overlap handling in the DSP (FastRPC) driver.

## 2026.12.07

_7 December 2026 · kernel [`c2478bd895f9`](https://github.com/YatogamiRaito/s20fe-kernel/commit/c2478bd895f9)_

First public release: One UI 9 (Android 17, security patch 2026-10-05) from the Galaxy S23 on the SM-G780G, with its own
4.19.325 kernel. No root.
