# What this build changes, and why

The system comes from the Galaxy S23 (SM-S911B) One UI 9 / Android 17 firmware. The vendor side (drivers, HALs) is the S20 FE
SM-G780G stock Android 11 vendor. Android 17 dropped several "legacy" paths that an Android 11 vendor still relies on, so a number of
changes are **required** just to boot and keep hardware working. Others are fixes or improvements. All of them are in
[`rom/un1ca-r8q.patch`](rom/un1ca-r8q.patch) (ROM) and the kernel source repository.

## Required to boot / unlock

| Change | Why it is needed |
|---|---|
| Vendor `ueventd.rc` path | Android 17 `ueventd` only reads `/vendor/etc/ueventd.rc`. Without the old `/vendor/ueventd.rc` rules, device nodes get wrong permissions, StrongBox fails and the phone bootloops. |
| SELinux 30.0 mapping | Android 17 removed the policy mapping for Android 11 (API 30) vendors. Restored so the vendor policy loads. |
| `/dev/ion` SELinux label | Restores a label Android 17 dropped; the Android 11 graphics/camera stack still uses ION. |
| Credential-encrypted storage unlock | Android 17 `vold` rejects the auth token format used by Android 11 vendors. Without this the phone cannot unlock user data after the first boot. |
| KnoxGuard off | The Android 17 framework looks for a newer KnoxGuard vendor service that the S20 FE does not have, and blocks. |
| FCM level, VINTF fixes | Declares what the S20 FE vendor actually provides so the framework does not wait for missing services. |
| Remove S23-only QCC app / system HAL / location daemon | They depend on Qualcomm services that exist on the S23 but not on the S20 FE; they ANR, wait forever or restart in a loop. |
| Vendor wakelocks | Android 11 vendor libraries take wakelocks through an interface Android 17 no longer serves. |
| foreground-boost cgroups | Android 17 task profiles expect cgroups the S20 FE init does not create. |
| Samsung C2 codec seccomp policy | The Android 11 codec service is killed by Android 17's syscall filter without this. |

## Hardware fixes

| Change | Why |
|---|---|
| Optical in-display fingerprint | The S20 FE display driver only enables high-brightness mode for a specific buffer flag; the S23 framework does not set it. |
| Video playback (`libgui` generation fix, OMX detached-surface off) | Android 17 changed surface reconnection in a way that breaks the S20 FE's legacy OMX video decoders ("Decoder init failed"). |
| Screen recording (`libstagefright` read fix) | A buffer size mismatch aborted screen recording. |
| Smart View | The Wi-Fi Display library calls an audio API whose signature changed in Android 17; a small compatibility shim is added. |
| Smart View / wireless DeX picture | The Wi-Fi Display library (built for Android 16) asked the graphics queue for its buffer usage through a slot that is a different function in Android 17, so every buffer was rejected and the screen stayed gray. The call and two changed object sizes are corrected. |
| Document scanning (Samsung Notes) | The page flattening model was missing and the page detection model was the S23 DSP build, which the S20 FE cannot run. The missing model is added and the S20 FE build of the detection model is kept. |
| Night photos | The S23 night processing library did not match the S20 FE camera stack; the S20 FE library is used. |
| Night mode in third-party camera apps (CameraX) | With a 16:9 capture, multi-frame night processing wrote past the end of the output buffer; the camera's memory guard (SMMU) then restarted the phone. Seen on the front and on the rear camera. Third-party night capture now uses a single frame on every camera; the Samsung Camera app is not affected. The image codec feature list is fixed too. |
| GPS (`loc_launcher`) | Starts the location launcher with the rights it needs on Android 17. |
| GPU driver packages | One UI 9 skipped the S20 FE GPU driver packages as "not allowed" preloads. |
| Battery information page | Shows health/cycle count without the battery authentication chip the S23 has. |
| Adaptive refresh rate | Adds the 60/120 Hz idle timers for the S20 FE panel. |
| Power HAL with hint sessions | Lets apps and SurfaceFlinger use performance hint sessions (smoother frames). |
| Samsung Camera 17.0 from the source firmware | The camera of the S23 One UI 9 firmware this ROM is built from (UN1CA put an older 16.x build over it). Fitted to the S20 FE by a script that changes only what does not fit this phone: |
| &nbsp;· EXIF model | Pictures the app encodes itself named the S23 (SM-S911B): the app targets Android 17, where the ROM's model override does not reach it, so the two places that name the phone for EXIF read the real model. |
| &nbsp;· 0.5x distortion correction | The S23 lens correction engine has its GPU program for the S23's Adreno 730 only, so 0.5x pictures were saved uncorrected. The S20 FE's own correction libraries (Adreno 650) are used. |
| &nbsp;· Back picture size button | 17.x shows a 12M / high resolution button on every phone, assuming a 50 MP main camera; on the 12 MP S20 FE its icon is missing and the camera crashed. It is shown only with a high resolution mode, as in 16.x. |
| Face recognition setup preview | The S20 FE face HAL sends each preview frame to the app instead of drawing it; the S23 Settings app does not draw them, so the preview stayed black. The frames are drawn as the stock app did. |
| Apps of the source firmware kept | UN1CA wrote older copies over seven One UI 9 apps (Game Booster 8.0 from a store cache, wallpapers and media search from the Galaxy S25+, a Link to Windows stub). They are removed so the firmware's own apps stay; Game Booster+ works again. The OK Google enrollment apps stay at the Ex3 generation: the S20 FE's audio DSP rejects Ex4 voice models. |
| Camera HDR switch | Adds the stock S20 FE "always apply HDR" option to UN1CA settings; the S23 camera app has no such menu item. |
| Front camera 32 MP toggle | Shown only in 3:4, where it changes the picture size. |
| Camera Assistant auto lens | Lets the auto lens switching option work, so the telephoto lens can stay at 3x. |
| Now Brief (Galaxy S26 Smart suggestions + Moments) | The S23 firmware ships the "basic" Smart suggestions build without the service the One UI 9 lock screen binds to for the Now Brief card. The apps are not in the patch (Samsung binaries); see the README for where builders get them. |
| "Hi Bixby" | The S23 app sent the audio DSP a voice model it cannot read, and the DSP crashed again and again. It now gets the 32-bit model. |
| Secure element on the 5G models | On the SM-G781B its service never started, because the bootloader does not report the chip. The stock agent app (`ESEServiceAgent`) is included on the 5G models. |
| Photo Remaster | Small pictures came out black or crashed the app, because the upscaler model the S23 configuration names was missing. The models already in the ROM are used. |
| Status bar size | A preference, not a fix: the clock, network speed, battery and notification icons are 15% larger. |
| Wallpapers | The wallpapers of the Galaxy S20 FE, S24 Ultra and S26 Ultra are added to the list of the S23's wallpaper package. The interactive ones run on the Samsung wallpaper app that is already in the ROM; their videos are re-encoded for this phone's screen. The picker of One UI 9 shows only the first wallpaper of each kind; this limit is removed. |
| Expert RAW | The app asks the ROM for its platform version, and needs one more value in the frames the camera library hands over, or some pictures come out dark. Both are in the ROM (by gagzr, pull request #8). The app itself is not. |
| HDR video brightness | The S23 framework raises the brightness of the whole screen for HDR video. This panel cannot dim the rest in return, so the raise is off. |
| Gallery's private album, Weather character | UN1CA turned the storage of the private album off; the animation of the character was not started on the SM8250. |
| Live Caption during calls, Pause USB Power Delivery, Wi-Fi Target Wake Time | Settings of One UI 9 this phone can serve; the pause needs kernel support that is new in 1.0.0. |
| Battery protection modes | The Adaptive and Maximum modes write to a battery driver interface the stock kernel does not have. It comes from Samsung's S23 driver, with the temperature and charging conditions of this phone kept. |
| Grip sensor (SM-G780G) | The sensor library slept for 2 seconds while it held the lock every other sensor needs. |
| Secure element daemon (Thales chips) | `sem_daemon` filled the memory on phones with this chip. |
| Fingerprint service at shutdown | It is stopped first; before, it could reset the phone while files were still being saved. |
| Raito Kernel app (formerly "Kernel updates") | Installs kernel-only update packages without a full ROM flash. It can also record a problem report, with personal data removed, for you to share. It installs ROM updates that hold only what changed. It checks the signed list once a day and notifies, can put back the kernel the last update replaced, and can replace the recovery with Skyward or OrangeFox. Source: [s20fe-updates](https://github.com/YatogamiRaito/s20fe-updates). |

## Memory and storage

| Change | Why |
|---|---|
| System apps compiled at build time | The compiled code of the source firmware does not fit the changed framework, so it was removed and the phone had to compile everything again. The build now compiles the finished ROM with the ROM's own compiler, following the layout of the source firmware. |
| Compiling after an update | A Play system update of ART makes the code in the ROM invalid. The most used apps are compiled a few minutes after the start, the rest while charging with the screen off. |
| Dalvik heap for 6–8 GB RAM | The vendor shipped low-RAM values. |
| ART code target `cortex-a55` (64-bit) | The stock value `kryo300` enables no ARMv8.2 feature, so compiled app code did not use the CPU's CRC32, LSE atomics, FP16 or dot product instructions. ART has no entry for the S20 FE's Kryo 585; `cortex-a55` matches what both of its core types support. |
| lmkd tuning from S23 | Matches the ported memory killer. 8 GB phones use the S23 values; 6 GB phones keep the stock S20 FE limits. |
| zram lz4 + recompression | Faster app switching; Samsung RAM Plus keeps working. |
| RAM Plus up to 12 GB | The size list was rounded down on the 8 GB S20 FE. |
| App compaction on | Off by default in the S23 firmware. |
| SSG I/O scheduler, APEX loop mounting | Matches the kernel's storage stack; fixes Play system updates. |

## Root
| Change | Why |
|---|---|
| BakaSU (formerly ReSukiSU, a KernelSU fork) in the kernel, manual hooks | Root that apps only get when the user grants it in the manager. Replaces KernelSU Next (legacy branch), whose bundled manager the 2026.12.12 kernel rejected: its certificate is larger than the 1 KiB the upstream code accepted; the limit is now 4 KiB. |
| Bundled manager, allowed as a system preload | One UI skips system apps that are not in its preload allow list; a sysconfig entry allows the manager. |
| NoMount in the kernel | Lets the NoMount module (a BakaSU metamodule) place module files by path redirection in the kernel instead of mounts, which apps can see. Imported by Shiroyura (s20fe-kernel pull request #2) from [maxsteeel/nomount](https://github.com/maxsteeel/nomount). |
| App hiding | Launcher, intent and permission queries went around the filter of UN1CA. They are covered now, and the root manager is always hidden from ordinary apps. |
| Manager signature | The kernel accepts only the bundled manager, signed with this ROM's key; other manager builds, including the official ones, are not recognised. |
| Manager: update check off, no "unofficial" notice | The bundled manager is BakaSU v1.0.0 (35341, commit `5a0e8dd6`, GPL-3.0; UAPI 7, the same as the kernel part: the two are updated together). Official managers cannot work with this kernel, so the manager does not offer updates and does not warn that it is not the official build. Only these two code paths were changed. |

## Installer
- The package checks `ro.boot.em.model` and installs only on the SM-G780G, SM-G781B, SM-G7810 and SM-G781N. It ships the SM-G780G vendor
  software; on the three 5G models, that model's own audio calibration, camera tuning, IPA firmware and secure element library are bind-mounted over
  the G780G files at early boot. The kernel carries their Samsung LSI NFC/eSE drivers and, for the SM-G781N, the Melfas touchscreen driver. The
  SM-G7810 and SM-G781N have not been tested on a phone.

## Removed apps
- Samsung's analytics agents (DeviceQualityAgent, DiagMonAgent, SOAgent), the Knox analytics uploader, ad consent, Amazon App Manager, OMC Agent
  (carrier app installer), the Samsung Kids installer, AR Emoji and Sticker Center, and two test apps.

## Kernel
The kernel is the [UN1CA](https://github.com/salvogiangri/UN1CA) S20 FE kernel (Linux 4.19) with many subsystems brought forward
from newer upstream Linux and the Android Common Kernel. Every backported change keeps a reference to the upstream commit it comes from.
Binder (Android's IPC) runs only on the Rust Binder driver; the C driver, kept as a fallback until 2026.12.15, is removed.
See the kernel repository for the full source.
