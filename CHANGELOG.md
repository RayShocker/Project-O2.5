# Project-O2.5 changelog

Newest first.

## Test build (2026-12-13, not released)

Base: S10 G973FXXS9DTK9 (One UI 2.5, Android 10), on the S10 G973FXXSGHWC1 (Android 12) kernel, `dtb` and `dtbo`.

- Boots on the Android 12 bootloader (P01, P03 – P05).
- adb at boot (P02, P06).
- Wi-Fi (P07).
- Camera: all lenses, photo and video (P08).
- Lock screen PIN (P09).
- Face unlock (P10).
- TIMA and attestation services no longer crash (P11).
- Device root key service works (P12).

Tested on my phone: fingerprint, Wi-Fi (saved networks kept after reboots), audio, YouTube, heavy GPU use, all camera lenses, video recording. Not tested yet: Bluetooth, SIM.
