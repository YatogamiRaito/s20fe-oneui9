# Changelog

Every release of Raito ROM for the Galaxy S20 FE, newest first. Downloads and checksums are on the [Releases](../../releases) page.
Updating from any earlier release keeps your data: see [Updating](README.md#already-on-this-rom-updating).
Why the ROM changes the stock firmware at all: [CHANGES.md](CHANGES.md). Türkçe: [CHANGELOG.tr.md](CHANGELOG.tr.md).

## 1.0.1

_29 December 2026 · kernel [`3b4c4de95ede`](https://github.com/YatogamiRaito/s20fe-kernel/commit/3b4c4de95ede)_

Everything new since 2026.12.23-2, for all four models. It replaces 1.0.0, which was withdrawn, and adds two fixes to it: the restart loop and slow charging.

> **Releases have numbers now.** 1.0.0 and 1.0.1 follow 2026.12.23-2. The last number goes up for fixes, the middle one for new things, the first one for a new Android
> or One UI.

> **Installing 1.0.1:** with the whole ROM zip, as before, also over 1.0.0; your data stays. The releases after it can come as small updates (see below).

### Added
- **Small updates from the app:** Raito Kernel 2.5.0 downloads only what changed since the ROM you have, usually tens of megabytes instead of 7 GB, and the
  recovery installs it with one restart. If you skipped releases, it goes through each of them in order. The packages and the list of releases are
  signed twice, with P-256 and with ML-DSA-87, which is made to withstand quantum computers. This needs the Skyward recovery of this release.
- **Ready for Expert RAW:** the ROM has the settings and the camera library change it needs, by gagzr (pull request #8). Thank you! The app is not
  part of the ROM: without a root module it needs gagzr's "v3.8 rootless" build or a newer one. We have only run it together with the module.
- **Live Caption during calls.**
- **Pause USB Power Delivery** in the game settings: the charger feeds the phone and not the battery while you play.
- **Battery protection:** the kernel supports the Adaptive and Maximum modes of One UI 9, with a limit between 80 and 95%, not only the older single one.
- **Wi-Fi Target Wake Time**, which lets the phone's Wi-Fi sleep between transfers on routers that support it.

### Changed
- **Newer kernel core, up to Linux 5.15** (9,349 upstream commits): networking, memory management, the processor scheduler, BPF, ext4, F2FS and the
  file system layer.
- **System apps come compiled:** earlier releases left that to the phone, so the first days after an update were slow. The apps you open most are
  compiled a few minutes after the update, the others while the phone charges with the screen off.
- **Smoother notification panel and home screen:** in our test the slowest tenth of the frames took 25 ms instead of 34 while swiping between pages.
  Short stutters can still happen.
- **Phones with 8 GB of memory** may keep more unused apps open.
- **App hiding** covers more of the ways an app can look for others, and the root manager is always hidden from ordinary apps.
- **USB Ethernet adapters with a Realtek chip** use the driver of upstream Linux.
- **The "Vulkan renderer" switch is gone:** it gave some videos wrong colours on this phone.

### Fixed
- **Restart loop of 1.0.0:** on phones whose grip sensor is an A96T3X6, the kernel crashed about 21 seconds into every start. Thanks to Talesz for the report and the log
  ([#10](https://github.com/YatogamiRaito/s20fe-oneui9/issues/10)). The driver of the sensor now reads its file the way the newer kernel core expects, and so does every other driver with the same mistake.
- **Slow charging with the screen on:** a rule of the stock firmware cut the charging power when the surface of the phone reached 35 °C, even with a cool battery. It now goes by the battery, from 40 °C.
- **HDR videos** on YouTube and Facebook made the whole screen jump in brightness and back.
- **Gallery's private album** did not work.
- **Weather:** the animated character stood still.
- **Notifications** for downloads, warnings and sync had a white circle behind a white icon.
- **SM-G780G:** turning the grip sensor off held up the brightness, the lock screen and starting apps for 2 to 4 seconds.
- **Phones with a Thales secure element** (some SM-G781B) froze after the start, because a service filled the memory. Not yet confirmed on such a phone.
- **Restarting:** the fingerprint service could reset the phone before its files were saved.
- **Always On Display:** with it turned on, apps were never compiled again after an update.
- **Camera:** the beauty settings of the source firmware were missing.

### Known
- Our own phone does not have the A96T3X6 grip sensor. gagzr found the same fix independently ([pull request #4](https://github.com/YatogamiRaito/s20fe-kernel/pull/4)) and ran it on an SM-G781B that has it: the phone starts and stays on. Thank you! The 1.0.1 build itself has not been tried on such a phone yet; please report how it goes.
- The new charging rule has not been measured with a fast charger yet.
- Expert RAW: a click from the lens when changing between 1x and 3x. A fix is being tested for a later release.

## 1.0.0

_28 December 2026 · kernel [`9881966d54ad`](https://github.com/YatogamiRaito/s20fe-kernel/commit/9881966d54ad)_

**Withdrawn on 28 December 2026:** it restarts again and again on phones whose grip sensor is an A96T3X6 ([#10](https://github.com/YatogamiRaito/s20fe-oneui9/issues/10)). Everything in it is part of 1.0.1.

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
