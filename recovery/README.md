# Recovery (OrangeFox for r8q)

The release ships the recovery this ROM was tested with, as Odin `.tar` files attached to the GitHub release:

| File | What |
|---|---|
| `OrangeFox-R12.0_3-Unofficial-r8q.tar` | OrangeFox Recovery R12.0_3, unofficial build for the Galaxy S20 FE Snapdragon (r8q). Flash in the Odin **AP** slot. |
| `vbmeta_disabled_G780G.tar` | Stock SM-G780G `vbmeta` with verification turned off. Flash in the Odin **USERDATA** slot together with the recovery, otherwise a custom recovery does not boot on a stock phone. |

SHA-256 checksums are listed in the release notes.

## Source and credits
- Built and maintained by **R0Xofficial**. Device tree: [R0Xofficial/android_device_samsung_r8q](https://github.com/R0Xofficial/android_device_samsung_r8q)
  (branch `fox_12.1`, commit `e05194ac3861`), newer builds: [R0Xofficial/OrangeFox-Releases-r8q-](https://github.com/R0Xofficial/OrangeFox-Releases-r8q-).
- r8q TWRP device tree base and recovery kernel by **ata_kaner**.
- Recovery kernel (`4.19.325-SM8250-Paradigma/d8dc74eb`, GPL-2.0): built from
  [ata-kaner/android_kernel_samsung_sm8250](https://github.com/ata-kaner/android_kernel_samsung_sm8250) commit
  `d8dc74eb6eb7068f01ce4b760ff6fe021a9dc638`. The same image is the device tree's `prebuilt/Image.gz`.
- Source archives of that kernel commit and of the device tree are attached to each release that ships the recovery.
- [OrangeFox Recovery](https://gitlab.com/OrangeFox) source (fox_12.1, GPL-3.0) and [TeamWin Recovery Project](https://github.com/TeamWin).

## Notes
- This recovery cannot decrypt the data partition of this ROM. That is expected; it is only used to sideload the ROM.
- If the screen stays black after booting into recovery, press the Power button once.
- Official alternative: [TWRP for r8q](https://twrp.me/samsung/samsunggalaxys20fe.html) also supports ADB sideload.
- Skyward recovery works as well. `install.ps1` and every command in the install guide (`adb sideload`,
  `adb shell twrp sideload`) work the same in Skyward and in OrangeFox.
