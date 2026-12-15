# Project-O2.5

One UI 2.5 (Android 10) for the **Samsung Galaxy S10 (SM-G973F, `beyond1lte`, Exynos 9820)** running on the **Android 12 bootloader** (`G973FXXSGHWC1`, bootloader rev 16).

The system, vendor, and product images come straight from the S10's own Android 10 firmware (`G973FXXS9DTK9`). Since Samsung's anti-rollback stops you from downgrading the bootloader to Android 10, it runs on the Android 12 kernel, `dtb`, and `dtbo`, with the Android 12 TEE client, camera, and Wi-Fi blobs backported into the Android 10 vendor so everything plays nicely with that kernel. Every single patch is documented over in [`patches/`](patches/).

## Status

Early test build (unreleased). Tested on my own SM-G973F.

| Feature | Status |
| --- | --- |
| Boot, encryption (FBE) | ✅ |
| Lock screen PIN | ✅ |
| Fingerprint | ✅ |
| Face unlock | ✅ |
| Wi-Fi | ✅ |
| Audio, video, GPU | ✅ |
| Camera (all lenses, photo, video) | ✅ |
| Samsung secure storage | ⚠️ known limitation (errors in logs); Wi-Fi works fine |
| Bluetooth | ⚠️ connects, but paired devices are lost after a reboot (secure storage); pair again after each reboot |
| SIM, calls, mobile data | ✅ |

## Requirements

- SM-G973F on bootloader revision 16 (Android 12).
- TWRP installed.
- Format Data: downgrading from Android 12 to Android 10 requires wiping everything on the phone.

## Safety

Flashing always carries the risk of bricking your device, so you're doing this at your own risk. Never flash stock Android 10 `dt`, `dtbo`, or signed `boot` images on a rev 16 bootloader. The bootloader will reject them (`REV. CHECK FAIL`), and even recovery will refuse to boot until you flash the Android 12 `dt`/`dtbo` back via Odin.

## Build

Build it yourself from the stock firmware: [BUILD.md](BUILD.md).

## License

GNU GPLv3 or later (GPL-3.0-or-later). Check [LICENSE](LICENSE) for details.