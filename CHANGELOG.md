# Project-O2.5 changelog

Listed from newest to oldest.

## rc1 (2026-12-20)

- First flashable zip. It keeps the data on an update, installs clean on an empty `/data`, and stops before writing when `/data` holds another ROM. Guide: [INSTALL.md](INSTALL.md).
- Fits the original S10 partition sizes, no repartitioning.
- adb asks for permission again: `ro.adb.secure` is back to stock (P02). Before, a new computer was refused without a dialog.
- Contains everything of the test build below.
- Known issue: `/data` must be changed to ext4 before flashing; with f2fs the phone restarts over and over.

## Test build (2026-12-20, unreleased)

- Secure Folder works: it can be created and opened, and its files are still there after a reboot (P18, P19, P21).
- Knox patches for Samsung Health and Secure Folder (P19). Inspired by [KnoxPatch](https://github.com/salvogiangri/KnoxPatch).
- The ART boot image is compiled for the patched jars, so apps run compiled again and the phone no longer stutters (P20).
- Kernel, branch `o2.5-ecryptfs` (P18): ecryptfs with the Samsung CC mode.
- Known issue: "Couldn't create Secure Folder" could appear after a successful creation, caused by a slow Samsung service. Not checked again since P20.

## Experimental kernel (2026-12-19, unreleased)

- Kernel, branch `o2.5-freqvar` (P18): no warnings left in the boot log. KernelSU-Next no longer reads SELinux IDs before the policy is loaded, and a Samsung debug file has the right permissions.
- Kernel: idle TEE threads no longer count in the load average (it was about 11 too high).
- Kernel: much less log spam from touch boost, CPU capacity updates and KernelSU-Next.
- Kernel: the kernel log keeps the whole boot for longer (4 MiB buffer).
- Kernel: KernelSU-Next stops its file read hook once `init.rc` has been read; before, it ran on every read.
- Kernel: the 3 compiler warnings of the full build are fixed.
- Tested: KernelSU-Next, fingerprint, face unlock.

## Experimental kernel (2026-12-18, unreleased)

- Kernel, branch `o2.5-freqvar` (P18): the CPU is no longer pushed to higher clocks at low load. Measured: about 6-8 % less battery current while scrolling and opening apps, apps open about 9 % faster, scrolling as smooth as before.

## Test build (2026-12-18, unreleased)

- Kernel: the `/proc/cmdline` flag replacement is written in Rust (P18). Same output as before, no reads or writes past the buffer.
- Tested: 2 days of daily use.

## Test build (2026-12-16, unreleased)

- Kernel: RayCore with KernelSU-Next and SUSFS, branch `o2.5` (P18).
- Kernel: all CPU cores come back after sleep (P18).
- `/data` is no longer encrypted (P17). Format Data when coming from an earlier build.
- Tested: Wi-Fi, Bluetooth, camera, vibration, GPU, KernelSU-Next.

## Test build (2026-12-15, unreleased)

- VaultKeeper starts again (P14).
- P15 (Bluetooth through VaultKeeper): no effect on this phone, not in the build.
- Bluetooth: paired devices are kept after a reboot (P16).

## Test build (2026-12-14, unreleased)

- Init waits for the TEE daemons again; the PROCA service starts (P13 undoes P03).
- Samsung secure storage: still a known limitation.
- SIM, calls and mobile data: tested, working.
- Build from stock firmware: `tools/build.sh`, `tools/verify.sh`, [BUILD.md](BUILD.md).

## Test build (2026-12-13, unreleased)

Base: S10 G973FXXS9DTK9 (One UI 2.5, Android 10) running on top of the S10 G973FXXSGHWC1 (Android 12) kernel, `dtb`, and `dtbo`.

- Boots properly on the Android 12 bootloader (P01, P03 – P05).
- Working `adb` right from boot (P02, P06).
- Wi-Fi works (P07).
- Camera works across all lenses for both photos and video (P08).
- Lock screen PIN works (P09).
- Face unlock works (P10).
- Fixed crashes in TIMA and attestation services (P11).
- Device root key service is up and running (P12).

Tested on my own phone: fingerprint scanner, Wi-Fi (saved networks survive reboots), audio, YouTube, heavy GPU workloads, all camera lenses, and video recording. Still need to test Bluetooth and SIM.