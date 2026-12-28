# Recovery for r8q: Skyward

The ROM is installed with ADB sideload from a recovery. This project's recovery is **Skyward**, shipped as Odin `.tar.md5`
files attached to the GitHub release and to [Skyward's own releases](https://github.com/YatogamiRaito/skyward/releases).
The installer (Raito Kernel Uploader) and every command in the install guide (`adb sideload`, `adb shell twrp sideload`) also work in OrangeFox and
TWRP, so if you already use one of them you do not have to switch.

| File | What |
|---|---|
| `Skyward-r8q-<commit>-<version>-AP.tar.md5` | Skyward. Flash in the Odin **AP** slot. |
| `Skyward-r8q-<commit>-<version>-readonly-AP.tar.md5` | The same Skyward in read-only mode: it never writes a partition, so it installs nothing. For trying Skyward safely first. |
| `vbmeta-disabled-SM-G780G.tar.md5`, `vbmeta-disabled-SM-G781B.tar.md5` | The stock `vbmeta` of each model with verification turned off. Flash the one of your model in the Odin **USERDATA** slot together with the recovery, otherwise a custom recovery does not boot on a stock phone. Only for the first install: if you already run this ROM, your vbmeta is already disabled. |

SHA-256 checksums are listed in the release notes.

## Skyward
[Skyward](https://github.com/YatogamiRaito/skyward) is a recovery written in Rust, ported to the S20 FE from
[kirklin/skyward](https://github.com/kirklin/skyward). On this phone it:
- boots this ROM's own kernel, so it reads the installed system (EROFS) and the phone's own partition table;
- installs ROM and kernel zips with ADB sideload over USB, or over Wi-Fi (Install → network sideload);
- marks the partitions that must never change (EFS/IMEI, bootloader, modem and calibration data) read-only while it runs;
  ROM and kernel zips write only what they need (system partitions, boot, dtbo);
- does the factory reset of the first install (Wipe → Factory reset → Keep nothing): it makes the data partition afresh and
  the ROM encrypts it on its first start. Before erasing it checks that the tools, the partitions and the charge are ready.
  We have not run it on an S20 FE ourselves; releases before 2026.12.15 used OrangeFox for this step.
- installs ROM updates that hold only what changed, several in one restart, and can take the last one back. Tried on the SM-G780G;
- installs its own updates from the Skyward releases. This has not been tried on a phone yet;
- reads USB drives in the phone's port. New in 1.0.0 and not tried on a phone yet.

Like other recoveries for this ROM, Skyward cannot decrypt the data partition. It does not need to: it sideloads and resets.

On the SM-G7810 and SM-G781N, use the Skyward of release 2026.12.23 or newer: older ones start read-only on them. The vbmeta files of
all four models are in the ROM release.

Tested on the SM-G780G. On the SM-G781B it uses the same kernel, but it has not been confirmed by an SM-G781B owner yet, and nobody has
tried it on the SM-G7810 and SM-G781N; try the read-only image first.

## Source and credits
- Source: [YatogamiRaito/skyward](https://github.com/YatogamiRaito/skyward) (AGPL-3.0-or-later), branch `main`; the commit is in
  the file name. Based on [kirklin/skyward](https://github.com/kirklin/skyward) by **kirklin** and contributors.
- Kernel: the ROM's kernel of the same release, built from [s20fe-kernel](https://github.com/YatogamiRaito/s20fe-kernel) (GPL-2.0);
  the commit is in the release notes.
- Ramdisk base: Samsung's stock SM-G780G recovery (`G780GXXSHEYJ1`), with Skyward added by `skyward-pack recovery`.
- Wi-Fi: wpa_supplicant 2.11 (BSD-3-Clause) with OpenSSL 3.0.15 (Apache-2.0) and libnl-tiny `40493a6` (LGPL-2.1), linked
  statically and built by `scripts/wpa_supplicant/build.sh` in the Skyward repository. Their exact source archives are attached to
  Skyward's release (`skyward-wpa_supplicant-sources.tar.gz`).
- Fonts: Open Sans and Kirk Mono (SIL Open Font License), licence files inside the image.

## Earlier releases
Releases up to 2026.12.13 shipped OrangeFox R12.0_3 (unofficial r8q build by **R0Xofficial**, device tree
[R0Xofficial/android_device_samsung_r8q](https://github.com/R0Xofficial/android_device_samsung_r8q) `fox_12.1` `e05194ac3861`,
recovery kernel by **ata_kaner**, [ata-kaner/android_kernel_samsung_sm8250](https://github.com/ata-kaner/android_kernel_samsung_sm8250)
`d8dc74eb6eb7`). Its source archives stay attached to those releases. Official alternative:
[TWRP for r8q](https://twrp.me/samsung/samsunggalaxys20fe.html).
