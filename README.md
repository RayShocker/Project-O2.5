<img src="./banner/banner_project-o2.5.jpg" width="100%" />

One UI 2.5 (Android 10) for the **Samsung Galaxy S10 (SM-G973F, `beyond1lte`, Exynos 9820)** running on the **Android 12 bootloader** (`G973FXXSGHWC1`, bootloader rev 16).

The system, vendor, and product images come straight from the S10's own Android 10 firmware (`G973FXXS9DTK9`). Since Samsung's anti-rollback stops you from downgrading the bootloader to Android 10, it runs on the RayCore kernel (KernelSU-Next, SUSFS) with the Android 12 `dtb` and `dtbo`, with the Android 12 TEE client, camera, and Wi-Fi blobs backported into the Android 10 vendor so everything plays nicely with that kernel. Every single patch is documented over in [`patches/`](patches/).

## Status

rc1, early test release. Tested on my own SM-G973F. Download: [Google Drive](https://drive.google.com/drive/folders/1uX2UwjBB3BbsFGbNA00CZ25UZvAVHNR2). Install guide: [INSTALL.md](INSTALL.md).

| Feature | Status |
| --- | --- |
| Boot | ✅ |
| Clean install | ⚠️ `/data` must be ext4 ([INSTALL.md](INSTALL.md)) |
| Update, data kept | ✅ |
| Data encryption | off (P17); Secure Folder has its own |
| KernelSU-Next | ✅ |
| Lock screen PIN | ✅ |
| Fingerprint | ✅ |
| Face unlock | ✅ |
| Wi-Fi | ✅ |
| Audio, video, GPU | ✅ |
| Camera (all lenses, photo, video) | ✅ |
| Samsung secure storage | ⚠️ known limitation (errors in logs); Wi-Fi and Bluetooth work fine |
| Bluetooth | ✅ paired devices kept after a reboot (P16) |
| SIM, calls, mobile data | ✅ |
| Secure Folder | ✅ with the experimental kernel (P18 – P21) |
| Encrypted SD card | not tested |

## Requirements

- SM-G973F on bootloader revision 16 (Android 12).
- TWRP installed.
- Format Data, then `/data` as ext4: downgrading from Android 12 to Android 10 requires wiping everything on the phone.
- No repartitioning: the images have the original S10 partition sizes.

## Safety

Flashing always carries the risk of bricking your device, so you're doing this at your own risk. Never flash stock Android 10 `dt`, `dtbo`, or signed `boot` images on a rev 16 bootloader. The bootloader will reject them (`REV. CHECK FAIL`), and even recovery will refuse to boot until you flash the Android 12 `dt`/`dtbo` back via Odin.

## Build

Build it yourself from the stock firmware: [BUILD.md](BUILD.md).

## License

GNU GPLv3 or later (GPL-3.0-or-later). Check [LICENSE](LICENSE) for details.