**English** | [Türkçe](README.tr.md)

# One UI 9 (Android 17) for Galaxy S20 FE — Snapdragon (SM-G780G, r8q)

An unofficial One UI 9 / Android 17 build for the **Snapdragon** Galaxy S20 FE, based on [UN1CA](https://github.com/salvogiangri/UN1CA),
with a heavily updated custom kernel.

> [!WARNING]
> Unofficial software. Unlocking the bootloader **wipes your phone** and **permanently trips Knox** (Samsung Pay, Secure Folder and some
> Samsung services stop working for good). Back up everything first. You install this at your own risk.

> [!IMPORTANT]
> **This ROM is built for its own kernel, [s20fe-kernel](https://github.com/YatogamiRaito/s20fe-kernel), and works only with it.**
> The kernel comes inside every release; do not replace it with another kernel (stock UN1CA, Wraith, other KernelSU builds or any other
> 4.19 kernel). The system side was developed and tested against kernel features and fixes that other S20 FE kernels do not have:
> - **RAM Plus with zram recompression:** recompressed pages are only safe to write to the RAM Plus swap file because of a fix in
>   this kernel. Elsewhere this can corrupt swapped-out app memory.
> - **Chrome and other Chromium apps:** Android 17 runs their native sandbox in a new zygote (`zygote_next`). This works with
>   this kernel. With other kernels (reported with Wraith) its child process can abort, and system_server is then restarted by
>   the watchdog after about a minute.
> - **Network:** the Android 17 BPF network loader only starts on kernels that report 5.10 or newer; this kernel does.
>
> Problems seen with another kernel, or with these patches on another ROM, are not bugs of this project.

| | |
|---|---|
| **Supported model** | **SM-G780G** (S20 FE, Snapdragon 865, codename `r8q`) — the only tested model |
| **Not supported** | SM-G780F (Exynos), SM-G781x (5G). Different hardware/firmware; do not flash |
| **Base firmware** | G780G stock One UI (BTU) vendor; system from Galaxy S23 (SM-S911B) One UI 9 |
| **Android** | 17 (SDK 37), One UI 9 |
| **Kernel** | Linux 4.19.325-cip137 with large backports (see below) |
| **Root** | BakaSU (a KernelSU fork), built in; off until you grant it |
| **Status** | Daily-driven on one device. See [Known issues](#known-issues) |
| **Latest release** | [2026.12.13](../../releases/latest) |

---

## What's new in 2026.12.13

- **Root now works, with BakaSU.** In 2026.12.12 the kernel did not recognise the bundled KernelSU Next manager, so root could
  not be granted to apps. 2026.12.13 fixes this and switches to [BakaSU](https://github.com/ReSukiSU/ReSukiSU) (formerly ReSukiSU),
  an actively developed KernelSU fork. The manager app ("BakaSU") comes preinstalled. Root is off until you grant it: no app gets
  root unless you allow it in the manager.
  - Updating from 2026.12.12: the KernelSU Next app is replaced by BakaSU. Root permissions you granted are kept. Installed
    modules stay, but not every module has been tested with BakaSU; if one misbehaves, reinstall it from BakaSU.
  - Do **not** install a BakaSU or KernelSU manager from GitHub or elsewhere: the kernel accepts only the bundled manager, which
    is signed with this ROM's key. Update checks are off.
  - If a module stops the phone from booting, press volume down a few times while the Samsung logo is shown: modules are disabled
    for that boot, so you can remove the module.
- **Installer and first-boot page** now show the ROM's name and where to get support.
- **Raito Kernel app** (formerly "Kernel updates"): new look with download progress and clearer messages, an About page, and
  safer kernel installs (old downloads are cleared first, and the recovery checks that it installs exactly the package the app chose).
- **Code built for the S20 FE's CPU (ARMv8.2):**
  - Android's app runtime now compiles for the CPU's features (CRC32, LSE atomics, FP16, dot product) instead of a plain
    ARMv8.0 target. The system framework switches on the first boot; apps switch as they are updated or optimised in the background.
  - Kernel: CRC32/CRC32C checksums (used by f2fs, ext4 and EROFS) now use the CPU's CRC32 instructions (backported from Linux 4.20),
    and the kernel's C and Rust code is built for the SM8250 CPU. The Rust binder now uses LSE atomic instructions.
  - These use the hardware properly; do not expect a phone that feels much faster.
- **Kernel log:** the kernel log buffer is now 4 MiB, so it keeps the whole boot (useful for bug reports).

## What was new in 2026.12.12

- **Kernel updates app:** kernel-only updates can be installed from the new "Kernel updates" app, without flashing the whole ROM.
- **Now Brief and Smart suggestions from the Galaxy S26.**
- **Camera:** new switch in UN1CA settings → Extra settings → "Always apply HDR to photos" (the stock S20 FE option); the front
  camera 32 MP toggle is shown only in 3:4, where it changes the picture size; Camera Assistant auto lens switching can be turned off.
- **Kernel:** more of the block layer brought forward (block, blk-mq, loop, device mapper, SCSI), plus seccomp and zram updates.
- **Installer:** the ROM now refuses to install on any model other than the SM-G780G.

Full list of changes and the reasons for them: [CHANGES.md](CHANGES.md). Older releases: [Releases](../../releases).

---

## Features

### System

| Feature | Status | Notes |
|---|---|---|
| One UI 9 / Android 17 | ✅ | Ported from Galaxy S23 |
| Optical in-display fingerprint | ✅ | HBM handling fixed for the S20 FE panel |
| Calls, VoLTE, VoWiFi, mobile data | ✅ | |
| Wi-Fi, Wi-Fi 6 hotspot, Bluetooth, NFC | ✅ | |
| Storage Share (SMB) | ✅ | In-kernel SMB server |
| RAM Plus | ✅ | Up to 12 GB |
| Glove mode (touch sensitivity) | ✅ | |
| HDR effect / video enhancer | ✅ | |
| Low heat mode | ✅ | Limits the top CPU and GPU speed |
| Play system updates | ✅ | |
| GPS / A-GPS (XTRA) | ✅ | |
| Video playback in apps (e.g. X) | ✅ | Decoder reconnect bug fixed |
| Smart View and wireless DeX | ✅ | Gray picture fixed |
| Document scanning (Samsung Notes) | ✅ | Automatic page detection and flattening |
| Night photos | ✅ | Samsung night processing step restored |
| Night mode in third-party camera apps (e.g. Instagram) | ✅ | Front and rear camera use a single frame |
| Root (BakaSU) | ✅ | Manager preinstalled; root only for apps you allow |
| Kernel-only updates | ✅ | "Kernel updates" app |
| Now Brief | ✅ | From Galaxy S26 |
| Always-on photo HDR switch | ✅ | UN1CA settings → Extra settings |
| Gallery long exposure | ⚠️ | Experimental |
| Game Booster+ | ❌ | See known issues |

### Kernel

The stock S20 FE kernel is Linux **4.19.113**. This kernel keeps the vendor-compatible 4.19 interface but brings many subsystems far
forward. Android sees it as a 5.10 kernel.

| Area | Stock | This kernel |
|---|---|---|
| Base / security fixes | 4.19.113 | **4.19.325-cip137** (Civil Infrastructure Platform long-term fixes) plus newer Qualcomm driver fixes |
| Memory management | 4.19 | **Largely upstream 5.10** |
| Memory reclaim | Classic LRU | **Multi-Gen LRU** (upstream 7.3 level) |
| Memory map | rbtree VMAs | **Maple tree + per-VMA locking** (6.x design) |
| RCU, locking, timekeeping/timers/vDSO, signals | 4.19 | **Upstream 5.10** |
| Binder (Android IPC) | C binder 4.19 | **Rust binder** from Android common kernel 6.18 (C binder kept as fallback) |
| Rust in kernel | — | **Rust support**, rustc 1.100 |
| File notifications | inotify 4.19 | **fanotify / inotify v7.4** |
| BPF | 4.19 | Verifier ≈5.12, BTF, cgroup BPF 5.18 features |
| Block layer, SCSI, device mapper | 4.19 | **Brought forward towards upstream 5.10** (in progress) |
| Storage | Legacy block path | **UFS blk-mq + SSG scheduler + HPB** |
| EROFS (system partitions) | 4.19 | **Upstream 5.15** |
| zram | 4.19 | Recompression, multiple algorithms (6.x) |
| Root | — | **BakaSU** (KernelSU fork; built in, manual hooks) |
| Hardening | — | mseal, clang FORTIFY, init-on-alloc, KFENCE, shadow call stack |
| Kernel image | 60 MB raw | 22 MB (gzip) |

---

## Roadmap

The long-term goal is a kernel whose core is genuinely at the **5.15** level, then **6.12**, while staying compatible with the stock
Android 11 vendor drivers.

| Area | Status |
|---|---|
| RCU, timekeeping, locking/IRQ core, signals | ✅ upstream 5.10 |
| Memory management | ✅ largely upstream 5.10 |
| Block layer + UFS | 🔄 brought forward towards 5.10, then 5.15 |
| VFS, ext4, new mount API, `openat2` | ⏳ |
| Networking core + netfilter | ⏳ |
| arm64 core | ⏳ |
| Remaining (crypto, tracing, cgroup, drivers) | ⏳ |
| Real kernel version number (once the core areas are done) | ⏳ |

---

## Installation

### What you need

| What | Where to get it | Needed for |
|---|---|---|
| Windows PC + USB-C cable | — | everything |
| Samsung USB driver for Windows | [developer.samsung.com/android-usb-driver](https://developer.samsung.com/android-usb-driver) (official) | first install |
| Odin3 (Samsung's download-mode flasher) | not published by Samsung; widely mirrored, check the checksum of what you download | first install only |
| OrangeFox recovery + vbmeta `.tar` | this project's [Releases](../../releases), see [Recovery](#recovery) | first install only |
| `install.ps1` + the release zip and its `.sha256` | [Releases](../../releases) | every install/update |
| Android platform-tools (adb) | downloaded automatically by `install.ps1` from [Google](https://developer.android.com/tools/releases/platform-tools) | every install/update |

### Recovery
The ROM is installed with ADB sideload from a TWRP-based recovery. The release includes the one it was tested with,
**OrangeFox R12.0_3** for r8q, and a matching `vbmeta` file. Source and credits: [recovery/README.md](recovery/README.md).

### Already on this ROM? Updating
You need only the new release zip, its `.sha256` and the new `install.ps1`. **No Odin, no stock firmware, no Format Data,
no wipe.** Your apps, files and settings are kept. This works from any earlier release of this ROM.
1. Put the three files in one folder on the PC.
2. Connect the phone (Android with USB debugging on, or in OrangeFox).
3. Run `powershell -ExecutionPolicy Bypass -File install.ps1 -Zip .\<file>.zip` (see [Installer](#installer)).
4. When it finishes, choose Reboot → System.

> [!CAUTION]
> OrangeFox's **Format Data** asks you to type `yes`. That erases everything on the phone. It is only for the first install
> from stock or another ROM. Never use it to update.

### First-time install (from stock)
1. **Back up everything.** This process erases the phone.
   The phone must already be on Android 13 stock firmware (bootloader `G780GXXU3DVK5` or newer); update it first if it is not.
2. Unlock the bootloader: Developer options → OEM unlocking, then in download mode long-press Volume Up. The phone resets.
3. In download mode, open Odin, untick "Auto Reboot", put `OrangeFox-R12.0_3-Unofficial-r8q.tar` in **AP** and
   `vbmeta_disabled_G780G.tar` in **USERDATA**, and press Start. Then hold Volume Up + Power to boot straight into recovery
   (if stock Android boots first, it replaces the custom recovery).
4. In recovery: **Wipe → Format Data** and type `yes` (only this once, when coming from stock or another ROM, because of
   encryption; it erases everything).
5. Run the installer (see below). The progress stops around 47% with "Total xfer: 1.00x" — that is normal.
6. Reboot to system. The first boot takes several minutes.

### Installer
`install.ps1` downloads adb from Google if needed, checks that the connected phone is an SM-G780G, verifies the file checksum,
reboots to recovery and sideloads the zip. It never formats or wipes anything. Put the zip and its `.sha256` next to it, then:

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1 -Zip .\<file>.zip
```

The phone can be running Android (USB debugging on), be in recovery, or already be on the sideload screen (the installer then asks
you to confirm the model).

While waiting for the zip, OrangeFox shows **"Installing OTA..."**, "Running OpenRecoveryScript" and "Starting ADB sideload
feature...". That is not an error. If Windows does not see the phone in this mode, the installer shows what Windows does see
(lines starting with `USB:`) and what to do: unplug the cable and plug it in again (turn the USB-C plug around if needed), or fix
the driver of the `SAMSUNG_Android` device. If it still fails, please paste the whole output into an issue.

When the transfer is done, the installer leaves the sideload screen by itself. Check that the OrangeFox log ends without errors,
then choose Reboot → System.

---

## Known issues

- **6 GB models:** this build uses the stock S20 FE memory limits on 6 GB phones (8 GB phones are unchanged). It has only been
  tested on an 8 GB phone, so feedback from 6 GB owners is welcome: please open an issue if apps reload often or the phone stutters.
- **Night photos in third-party apps** (e.g. Instagram) use a single frame, so they can be noisier than with the Samsung Camera
  app. Multi-frame processing in these apps restarted the phone (it also did on the older One UI 8 builds of this port).
- **Banking apps:** some banking apps may not open on this build.
- **BakaSU manager:** keep the bundled version. The kernel does not accept other manager builds (see above).
- **Game Booster+** crashes (outdated cached Galaxy Store data).
- Sending photos/videos to a TV (media sharing) is not tested yet.
- Some harmless SELinux denials from camera/DRK services in the log.

---

## Credits

- [UN1CA](https://github.com/salvogiangri/UN1CA) by salvogiangri and contributors — the ROM build system this is based on
- The Linux kernel community, [CIP](https://www.cip-project.org/) and the [Android Common Kernel](https://android.googlesource.com/kernel/common/)
- Samsung for the original firmware and kernel sources
- [OrangeFox Recovery](https://orangefox.download/) and [TWRP](https://twrp.me/)

## License and source code

The kernel is licensed under **GPL-2.0** and the build system under **GPL-3.0**. Source for every release:

- **ROM:** [UN1CA](https://github.com/salvogiangri/UN1CA) at commit `9f8add9e7fbb` plus [`rom/un1ca-r8q.patch`](rom/un1ca-r8q.patch)
  (`git checkout 9f8add9e7fbb && git apply rom/un1ca-r8q.patch`, then build with `source buildenv.sh r8q && ./scripts/make_rom.sh`).
  To build with this project's kernel, set `UNICA_LOCAL_KERNEL` to the `boot.img` built from the kernel repository; without it the
  UN1CA kernel release is downloaded. The S23 firmware download also needs `SOURCE_FIRMWARE_IMEI` set to the IMEI of
  an SM-S911B.
  The Galaxy S26 Now Brief apps are Samsung binaries and are not in the patch: copy `system/priv-app/SamsungSmartSuggestions/SamsungSmartSuggestions.apk`
  and `system/priv-app/Moments/Moments.apk` from the SM-S948B firmware `S948BXXS7BZL3` into `target/r8q/patches/nowbrief_s26/`
  (same paths) before building.
- **BakaSU manager:** the bundled APK is the [BakaSU](https://github.com/ReSukiSU/ReSukiSU) manager v4.2.0-rc3 (35308,
  commit `ee6f4c6d`, GPL-3.0), arm64 release build, with two changes in its code: the "check for updates" setting defaults to off,
  and the "not the official manager" notice is not shown (official managers cannot work with this kernel). It is re-signed with
  this ROM's own key, which the kernel accepts as the only manager.
- **Kernel:** [YatogamiRaito/s20fe-kernel](https://github.com/YatogamiRaito/s20fe-kernel) (build notes in `README.r8q.md`,
  list of backported upstream commits in `BACKPORTS.tsv`)
- What the changes do and why: [CHANGES.md](CHANGES.md)

Samsung firmware components remain the property of Samsung.

This project is not affiliated with or endorsed by Samsung.
