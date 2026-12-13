# Project-O2

One UI 2.5 (Android 10) for the **Samsung Galaxy S10 (SM-G973F, `beyond1lte`, Exynos 9820)** on the **Android 12 bootloader** (`G973FXXSGHWC1`, bootloader revision 16).

The system, vendor and product are the S10's own Android 10 firmware (`G973FXXS9DTK9`). The bootloader cannot go back to Android 10, so the kernel, `dtb` and `dtbo` are the Android 12 ones, and the Android 10 vendor gets the Android 12 TEE client and camera and Wi-Fi parts it needs to run on that kernel. Every change is listed in [`patches/`](patches/).

## Status

Test build, not released. Tested on one SM-G973F.

| Feature | Status |
| --- | --- |
| Boot, encryption (FBE) | ✅ |
| Lock screen PIN | ✅ |
| Fingerprint | ✅ |
| Face unlock | ✅ |
| Wi-Fi | ✅ |
| Audio, video, GPU | ✅ |
| Camera (all lenses, photo, video) | ✅ |
| Samsung secure storage | ❌ error in log; Wi-Fi not affected |
| Bluetooth | not tested |
| SIM, calls, mobile data | not tested |

## Requirements

- SM-G973F on bootloader revision 16 (Android 12).
- TWRP.
- Format Data: going from Android 12 to Android 10 wipes everything on the phone.

## Safety

Flashing can brick your phone; you do it at your own risk. Never flash the stock Android 10 `dt`, `dtbo` or signed `boot` images on a revision 16 bootloader: it refuses them (`REV. CHECK FAIL`) and recovery stops booting too, until the Android 12 `dt`/`dtbo` are written back with Odin.

## License

GNU GPLv3. See [LICENSE](LICENSE).
