# Changelog

Every release of Raito ROM for the Galaxy S20 FE, newest first. Downloads and checksums are on the [Releases](../../releases) page.
Updating from any earlier release keeps your data: see [Updating](README.md#already-on-this-rom-updating).
Why the ROM changes the stock firmware at all: [CHANGES.md](CHANGES.md). Türkçe: [CHANGELOG.tr.md](CHANGELOG.tr.md).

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
