**English** | [Türkçe](README.tr.md)

# One UI 9 (Android 17) for Galaxy S20 FE — Snapdragon (SM-G780G, SM-G781B, SM-G7810, SM-G781N, r8q)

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
| **Supported models** | **SM-G780G** (S20 FE, Snapdragon 865, codename `r8q`) and **SM-G781B** (S20 FE 5G, same board); **SM-G7810** (S20 FE 5G, China/Hong Kong) and **SM-G781N** (S20 FE 5G, Korea) are supported but not tested on a phone by us. One ROM and one kernel for all models |
| **Not supported** | SM-G780F (Exynos) and the US/Canada variants (SM-G781U, U1, W, V). Different hardware/firmware; do not flash. The installer refuses them |
| **Base firmware** | G780G stock One UI (BTU) vendor; system from Galaxy S23 (SM-S911B) One UI 9 |
| **Android** | 17 (SDK 37), One UI 9 |
| **Kernel** | Linux 4.19.325-cip137 with large backports (see below) |
| **Root** | BakaSU (a KernelSU fork), built in; off until you grant it |
| **Status** | Daily-driven on one device. See [Known issues](#known-issues) |
| **Latest release** | [1.0.3](../../releases/latest) |
| **Telegram group** | [t.me/raitoproject](https://t.me/raitoproject) |

---

## What's new in 1.0.3

- **On 1.0.1**, the Raito Kernel app offers a small update (165 MB) with Skyward, OrangeFox or TWRP; it first updates itself to 2.6.0. From any other release, install the whole ROM zip. Your data stays either way.
- **Fixed:** restarts with a microSD card in the phone, crashes of Gallery, Samsung Video and Voice Recorder, white notification icons on a light lock screen, settings of the Gallery widget, module zips in BakaSU, a freeze after the start on some phones.
- **Smoother quick settings** on a warm phone.
- **Camera:** 3x lens in Pro, Pro Video and Portrait, 4K at up to 120 fps (main camera), 1080p at 120 and 240 fps.
- **App lock** of Samsung, in Settings → Advanced features.
- **Smart View** stays connected to TVs that are not Samsung.
- **Settings search** finds a setting by what you mean.
- **Kernel:** more than 150 fixes from newer Linux; a kernel that hangs at the start restarts into the recovery.
- **Motion smoothness** offers 60 and 120 Hz; the adaptive mode is gone, it made dark screens flicker.

Every release and what changed in it: **[CHANGELOG.md](CHANGELOG.md)**. Why the ROM changes the stock firmware: [CHANGES.md](CHANGES.md).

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
| Samsung Camera 17.0 | ✅ | One UI 9 camera, fitted to the S20 FE: EXIF model, 0.5x lens distortion correction, motion photos |
| Night photos | ✅ | Samsung night processing step restored |
| Night mode in third-party camera apps (e.g. Instagram) | ✅ | Front and rear camera use a single frame |
| Wallpapers of the S20 FE, S24 Ultra and S26 Ultra | ✅ | Next to the S23's own, the interactive ones included |
| Root (BakaSU) | ✅ | BakaSU v1.0.0 (UAPI 7); manager preinstalled; root only for apps you allow |
| SuSFS (hide root from chosen apps) | ✅ | Kernel side built in; install the SuSFS module v2.4.0 from the release |
| NoMount (module files without mounts) | ✅ | Kernel side built in; used by the [NoMount](https://github.com/maxsteeel/nomount) module |
| Face recognition | ✅ | Camera preview while registering a face fixed |
| Small ROM updates (only what changed) | ✅ | "Raito Kernel" app 2.6.0 with Skyward, OrangeFox or TWRP; from 1.0.1 on |
| Kernel-only updates | ✅ | "Raito Kernel" app; it can also return to the previous kernel and change the recovery |
| Now Brief | ✅ | From Galaxy S26 |
| Always-on photo HDR switch | ✅ | UN1CA settings → Extra settings |
| Google Photos unlimited storage (original quality) | ✅ | From UN1CA, on by default: UN1CA settings → Extra settings → "Unlimited storage on Google Photos". Confirmed by a user |
| Gallery long exposure | ⚠️ | Experimental |
| Game Booster 9.0 and Game Booster+ | ✅ | One UI 9 version from the S23 firmware |

### Kernel

The stock S20 FE kernel is Linux **4.19.113**. This kernel keeps the vendor-compatible 4.19 interface but brings many subsystems far
forward. Android sees it as a 5.10 kernel.

| Area | Stock | This kernel |
|---|---|---|
| Base / security fixes | 4.19.113 | **4.19.325-cip137** (Civil Infrastructure Platform long-term fixes) plus newer Qualcomm driver fixes |
| Memory management | 4.19 | **Brought forward towards upstream 5.15** |
| Memory reclaim | Classic LRU | **Multi-Gen LRU** (upstream 7.3 level) |
| Memory map | rbtree VMAs | **Maple tree + per-VMA locking** (6.x design) |
| RCU, locking, timekeeping/timers/vDSO, signals | 4.19 | **Upstream 5.15** |
| Binder (Android IPC) | C binder 4.19 | **Rust binder** from Android common kernel 6.18, the only binder driver (C binder removed) |
| Rust in kernel | — | **Rust support**, rustc 1.100 |
| File notifications | inotify 4.19 | **fanotify / inotify v7.4** |
| Networking (core, IPv4/IPv6, TCP, netfilter, XDP) | 4.19 | **Brought forward towards upstream 5.15** |
| File system layer, ext4, F2FS, FUSE, overlayfs | 4.19 | **Brought forward towards upstream 5.15**, F2FS with newer fixes |
| Processor scheduler | 4.19 | Upstream changes up to 5.15 in load balancing, wakeup path, PELT and schedutil |
| BPF | 4.19 | Brought forward towards upstream 5.15, BTF, cgroup BPF 5.18 features |
| Block layer, SCSI, device mapper | 4.19 | **Brought forward towards upstream 5.15** (in progress) |
| Storage | Legacy block path | **UFS blk-mq + SSG scheduler + HPB** |
| EROFS (system partitions) | 4.19 | **Upstream 5.15** |
| zram | 4.19 | Recompression, multiple algorithms (6.x) |
| Root | — | **BakaSU** (KernelSU fork; built in, manual hooks) |
| Systemless modules | Mounts | **NoMount** (path redirection in the VFS, no mounts) and SuSFS 2.4.0 |
| Hardening | — | mseal, clang FORTIFY, init-on-alloc, KFENCE, shadow call stack |
| Kernel image | 60 MB raw | 22 MB (gzip) |

---

## Roadmap

The long-term goal is a kernel whose core is genuinely at the **5.15** level, then **6.12**, while staying compatible with the stock
Android 11 vendor drivers.

| Area | Status |
|---|---|
| RCU, timekeeping, locking/IRQ core, signals | ✅ upstream 5.15 |
| Memory management | 🔄 brought forward towards 5.15 |
| Block layer + UFS | 🔄 brought forward towards 5.15 |
| VFS, ext4, F2FS | 🔄 brought forward towards 5.15 |
| Networking core + netfilter | 🔄 brought forward towards 5.15 |
| Processor scheduler | 🔄 parts of 5.15 |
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
| Recovery (Skyward) + vbmeta `.tar.md5` | Skyward: [its release](https://github.com/YatogamiRaito/skyward/releases/latest); vbmeta: this project's [Releases](../../releases). See [Recovery](#recovery) | first install only |
| **Raito Kernel Uploader** (`raito-kernel-uploader.exe`), the installer | [its release](https://github.com/YatogamiRaito/raito-kernel-uploader/releases/latest) | every install/update |
| The ROM zip and its `.sha256` | [yatogami.com/s20fe](https://yatogami.com/s20fe/) (the newest version; the installer and the recovery are there too) | every install/update |
| Android platform-tools (adb) | downloaded automatically by the installer from [Google](https://developer.android.com/tools/releases/platform-tools) | every install/update |

### Recovery
The ROM is installed with ADB sideload from the recovery. This project's recovery is **Skyward**, published as
[its own release](https://github.com/YatogamiRaito/skyward/releases/latest) (also as a read-only image for trying it safely); the ROM release carries the `vbmeta` files for the
first install. Every command in this guide
(the installer, `adb sideload`, `adb shell twrp sideload`) also works in OrangeFox and TWRP, so if you already use one of them
you do not have to switch. Source and credits: [recovery/README.md](recovery/README.md).

**Back up before you start OrangeFox R12.0_4 or newer, or TWRP 3.7.1_12-9, with this ROM.** They try to decrypt your data. We have not tried that with this
ROM, and from their code we cannot rule out that your data becomes unreadable for good. Skyward does not decrypt data on the S20 FE.

### Already on this ROM? Updating
You need only the new release zip, its `.sha256` and the installer, `raito-kernel-uploader.exe`. **No Odin, no stock firmware, no Format Data,
no wipe.** Your apps, files and settings are kept. This works from any earlier release of this ROM.
1. Put the three files in one folder on the PC.
2. Connect the phone (Android with USB debugging on, or in the recovery).
3. Double-click `raito-kernel-uploader.exe` and press **Check the zip and the phone** (see [Installer](#installer)).
4. When it finishes, choose Reboot → System.

> [!CAUTION]
> A **factory reset / Format Data** in the recovery (Skyward: Wipe → Factory reset) erases everything on the phone. It is only
> for the first install from stock or another ROM. Never use it to update.

> **SM-G7810 and SM-G781N:** use this release or a newer one, with the Skyward of the same release. Older ones refuse these models. We have
> not tried the first-time install on them; if something goes wrong, please open an issue.

### First-time install (from stock)
1. **Back up everything.** This process erases the phone.
   The phone must already be on Android 13 stock firmware (bootloader `G780GXXU3DVK5` or newer on the SM-G780G, `G781BXXU4GVK6`
   or newer on the SM-G781B, `G7810ZCU3GVK7` / `G7810ZHU3GVK6` on the SM-G7810, `G781NKSU3FVK6` on the SM-G781N); update it first if it is not.
2. Unlock the bootloader: Developer options → OEM unlocking, then in download mode long-press Volume Up. The phone resets.
3. In download mode, open Odin, untick "Auto Reboot", put `Skyward-r8q-…-AP.tar.md5` in **AP** and the vbmeta file of your
   model (`vbmeta-disabled-SM-….tar.md5`, with the name of your model) in **USERDATA**, and press Start. When
   Odin says PASS, hold Volume Down + Power until the screen goes off, then at once hold Volume Up + Power with the USB cable
   connected until Skyward appears (if stock Android boots first, it replaces the custom recovery).
4. In Skyward: **Wipe → Factory reset → Keep nothing**, then slide to confirm. This is needed only this once, when coming from
   stock or another ROM, because of encryption; it erases everything. We have not run Skyward's
   factory reset on an S20 FE ourselves (releases before 2026.12.15 used OrangeFox for this step). If it stops with an error, do not start the system: note what the
   screen says and open an issue.
5. Run the installer (see below). The progress stops around 47% with "Total xfer: 1.00x" — that is normal.
6. Reboot to system. The first boot takes several minutes: the phone encrypts its storage and sets up every app. **Do not turn it
   off or force a restart while the Samsung logo is shown.**

**If the first boot does not finish** (Skyward comes back with "Can't start the system", the phone keeps restarting, or it is still
on the logo after about 15 minutes):
1. Go back to Skyward: hold Volume Down + Power until the screen goes off, then at once hold Volume Up + Power with the USB cable
   connected.
2. Before anything else, export the logs (Logs → Export) and copy them with `adb pull /skyward/run/logs`. They show why the boot
   stopped, and they are gone after a reboot. Please attach them to an issue.
3. Do step 4 again (**Keep nothing**) and reboot to system. The factory reset does not touch the installed ROM, so the zip is
   needed again only if this does not help.

### Installer
[Raito Kernel Uploader](https://github.com/YatogamiRaito/raito-kernel-uploader) is a single Windows exe; nothing has to be
installed. It downloads adb from Google if needed, checks that the connected phone is a supported model, verifies the file
checksum, says whether the phone needs stock firmware or Format Data first, reboots to recovery and sideloads the zip. It works
the same with Skyward and OrangeFox and never formats or wipes anything.

1. Download `raito-kernel-uploader.exe` from [its release](https://github.com/YatogamiRaito/raito-kernel-uploader/releases/latest) and
   put it in the same folder as the zip and its `.sha256`.
2. Double-click it. The exe is not signed, so Windows may say "Windows protected your PC": choose **More info**, then
   **Run anyway**.
3. Press **Check the zip and the phone**. It asks once more before the phone restarts.

It also runs in a terminal: `raito-kernel-uploader.exe <file>.zip`. If something goes wrong on the phone, **Save a log** in the
same window makes the file to attach to an issue.

The phone can be running Android (USB debugging on), be in recovery, or already be on the sideload screen (the installer then asks
you to confirm the model).

While waiting for the zip, Skyward shows its sideload page; OrangeFox shows **"Installing OTA..."**, "Running
OpenRecoveryScript" and "Starting ADB sideload feature...". That is not an error. If Windows does not see the phone in this
mode, the installer shows what Windows does see
(lines starting with `USB:`) and what to do: unplug the cable and plug it in again (turn the USB-C plug around if needed), or fix
the driver of the `SAMSUNG_Android` device. If it still fails, please paste the whole output into an issue.

When the transfer is done, check on the phone that the install ended without errors (Skyward: the result page; OrangeFox: the
end of the log; the installer takes OrangeFox off the sideload screen by itself), then choose Reboot → System.

---

## Known issues

- **Banking apps:** some banking apps with strict security checks may not open on this build.
- **BakaSU manager:** keep the bundled version. Do not install a BakaSU or KernelSU manager from GitHub or elsewhere: the kernel
  accepts only the bundled manager, which is signed with this ROM's key. Update checks are off.
- **A root module stops the phone from booting:** press volume down a few times while the Samsung logo is shown. Modules are
  disabled for that boot, so you can remove the module.
- **Zygisk:** modules that load a GKI kernel module (e.g. YukiZygisk) cannot work on this 4.19 kernel; Zygisk Next works.
- Some harmless SELinux denials in the log (vendor and Knox services looking up services or properties they are not allowed to use).

---

## Credits

- [UN1CA](https://github.com/salvogiangri/UN1CA) by salvogiangri and contributors — the ROM build system this is based on
- The Linux kernel community, [CIP](https://www.cip-project.org/) and the [Android Common Kernel](https://android.googlesource.com/kernel/common/)
- Samsung for the original firmware and kernel sources
- [SuSFS](https://gitlab.com/simonpunk/susfs4ksu) by simonpunk; its port to this kernel started from pull request #1 by Neko-k8 (Shiroyura)
- [NoMount](https://github.com/maxsteeel/nomount) by maxsteeel; brought to this kernel by Shiroyura (pull request #2)
- [Skyward](https://github.com/kirklin/skyward) by kirklin and contributors — the recovery this ROM ships, ported to the S20 FE in
  [YatogamiRaito/skyward](https://github.com/YatogamiRaito/skyward)
- [OrangeFox Recovery](https://orangefox.download/) (r8q build by R0Xofficial) and [TWRP](https://twrp.me/), used by earlier releases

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
  The Audio eraser files of the Galaxy S24 Ultra are not in the patch either: copy the files that `prebuilts/samsung/e3qxxx/file_context-system` names from the
  SM-S928B firmware `S928BXXS6EZK1` into `prebuilts/samsung/e3qxxx/system/` (same paths, without the leading `/system`) before building.
  The wallpapers in `target/r8q/patches/wallpapers/res` are Samsung's and are not in the patch either.
- **BakaSU manager:** the bundled APK is the [BakaSU](https://github.com/ReSukiSU/ReSukiSU) manager v1.0.0 (35341,
  commit `5a0e8dd6`, GPL-3.0), arm64 release build, with two changes in its code: the update checks default to off,
  and the "not the official manager" check expects this ROM's key (official managers cannot work with this kernel). It is re-signed with
  this ROM's own key, which the kernel accepts as the only manager.
- **Kernel:** [YatogamiRaito/s20fe-kernel](https://github.com/YatogamiRaito/s20fe-kernel) (build notes in `README.r8q.md`,
  list of backported upstream commits in `BACKPORTS.tsv`)
- What the changes do and why: [CHANGES.md](CHANGES.md)

Samsung firmware components remain the property of Samsung.

This project is not affiliated with or endorsed by Samsung.
