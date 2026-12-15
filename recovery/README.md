# Recovery for r8q: OrangeFox and Skyward

The ROM is installed with ADB sideload from a recovery. **Skyward** is this project's recovery. **OrangeFox** is used once,
for the Format Data of the first install from stock: this ROM's data partition uses metadata encryption, which Skyward cannot
rebuild safely yet, so Skyward refuses Format Data on this phone.
`install.ps1` and every command in the install guide (`adb sideload`, `adb shell twrp sideload`) work the same in both, and both
use the same USB ids, so the same driver. If you already use OrangeFox, you do not have to switch. Skyward also has its own
releases: [YatogamiRaito/skyward](https://github.com/YatogamiRaito/skyward/releases).

| File | What |
|---|---|
| `OrangeFox-R12.0_3-Unofficial-r8q.tar` | OrangeFox Recovery R12.0_3, unofficial build for the Galaxy S20 FE Snapdragon (r8q). Flash in the Odin **AP** slot. |
| `Skyward-r8q-<commit>-<date>-AP.tar.md5` | Skyward recovery (see below). Flash in the Odin **AP** slot. |
| `Skyward-r8q-<commit>-<date>-readonly-AP.tar.md5` | The same Skyward in read-only mode: it never writes a partition, so it installs nothing. For trying Skyward safely first. |
| `vbmeta-disabled-SM-G781B.tar.md5` | The same for the SM-G781B (its own stock `vbmeta`). Odin **USERDATA** slot, first install only. |
| `vbmeta_disabled_G780G.tar` | Stock SM-G780G `vbmeta` with verification turned off. Flash in the Odin **USERDATA** slot together with the recovery, otherwise a custom recovery does not boot on a stock phone. Only for the first install: if you already run this ROM, your vbmeta is already disabled. |

SHA-256 checksums are listed in the release notes.

## Skyward
[Skyward](https://github.com/YatogamiRaito/skyward) is a recovery written in Rust, ported to the S20 FE from
[kirklin/skyward](https://github.com/kirklin/skyward). On this phone it:
- boots this ROM's own kernel, so it can read the installed system (EROFS) and the phone's own partition table;
- installs ROM and kernel zips with ADB sideload over USB, or over Wi-Fi (Install → network sideload);
- marks the partitions that must never change (EFS/IMEI, bootloader, modem and calibration data) read-only while it runs;
  ROM and kernel zips write only what they need (system partitions, boot, dtbo).

Tested on the SM-G780G. On the SM-G781B it uses the same kernel, but it has not been confirmed by an SM-G781B owner yet; try the
read-only image first.

Like OrangeFox, Skyward cannot decrypt the data partition of this ROM. It does not need to: it only sideloads.

## Source and credits

### Skyward
- Source: [YatogamiRaito/skyward](https://github.com/YatogamiRaito/skyward) (GPL-3.0-or-later), branch `main`; the commit is in the
  file name. Based on [kirklin/skyward](https://github.com/kirklin/skyward) by **kirklin** and contributors.
- Kernel: the ROM's kernel of the same release, built from [s20fe-kernel](https://github.com/YatogamiRaito/s20fe-kernel) (GPL-2.0);
  the commit is in the release notes.
- Ramdisk base: Samsung's stock SM-G780G recovery (`G780GXXSHEYJ1`), with Skyward added by `skyward-pack recovery`.
- Wi-Fi: wpa_supplicant 2.11 (BSD-3-Clause) with OpenSSL 3.0.15 (Apache-2.0) and libnl-tiny `40493a6` (LGPL-2.1), linked
  statically and built by `scripts/wpa_supplicant/build.sh` in the Skyward repository. Their exact source archives are attached to
  each release that ships Skyward (`skyward-wpa_supplicant-sources.tar.gz`).
- Fonts: Open Sans and Kirk Mono (SIL Open Font License), licence files inside the image.

### OrangeFox
- Built and maintained by **R0Xofficial**. Device tree: [R0Xofficial/android_device_samsung_r8q](https://github.com/R0Xofficial/android_device_samsung_r8q)
  (branch `fox_12.1`, commit `e05194ac3861`), newer builds: [R0Xofficial/OrangeFox-Releases-r8q-](https://github.com/R0Xofficial/OrangeFox-Releases-r8q-).
- r8q TWRP device tree base and recovery kernel by **ata_kaner**.
- Recovery kernel (`4.19.325-SM8250-Paradigma/d8dc74eb`, GPL-2.0): built from
  [ata-kaner/android_kernel_samsung_sm8250](https://github.com/ata-kaner/android_kernel_samsung_sm8250) commit
  `d8dc74eb6eb7068f01ce4b760ff6fe021a9dc638`. The same image is the device tree's `prebuilt/Image.gz`.
- Source archives of that kernel commit and of the device tree are attached to each release that ships the recovery.
- [OrangeFox Recovery](https://gitlab.com/OrangeFox) source (fox_12.1, GPL-3.0) and [TeamWin Recovery Project](https://github.com/TeamWin).

## Notes
- If the OrangeFox screen stays black after booting into recovery, press the Power button once.
- Official alternative: [TWRP for r8q](https://twrp.me/samsung/samsunggalaxys20fe.html) also supports ADB sideload.
