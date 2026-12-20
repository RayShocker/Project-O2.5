# Patches

One folder per group of changes. The number is the patch number used in the [CHANGELOG](../CHANGELOG.md).
Base: stock S10 G973FXXS9DTK9 (Android 10). Files taken from Android 12 come from stock S10 G973FXXSGHWC1.

| Folder | Patch | Image | What it changes |
| --- | --- | --- | --- |
| [`P01_boot/`](P01_boot/) | P01 | `boot`, `vbmeta`, `dtb`, `dtbo` | the byte patches of the A12 boot image, the vbmeta fields, the A12 dtb/dtbo |
| [`P02-P06_init/`](P02-P06_init/) | P02, P03, P05, P06 | `system`, `vendor` | the `prop.default`, `teegris_v3.rc`, `ueventd.rc` and `default.prop` lines |
| [`P04-P12_tee/`](P04-P12_tee/) | P04, P09 – P12 | `vendor`, `system` | the TEE files from A12 and the Q files kept |
| [`P07_wifi/`](P07_wifi/) | P07 | `vendor` | the Wi-Fi files from A12 |
| [`P08_camera/`](P08_camera/) | P08 | `vendor` | the camera files from A12, the byte patch, the `vendor_file_contexts` lines. `libcamshm.patch`: the camera shim |
| [`P13_init/`](P13_init/) | P13 | `system`, `vendor` | the `teegris_v3.rc` lines |
| [`P14_tee/`](P14_tee/) | P14 | `vendor` | the Q file kept |
| [`P15_bluetooth/`](P15_bluetooth/) | P15 | `system` | not relevant, not in the build |
| [`P16_bluetooth/`](P16_bluetooth/) | P16 | `system` | the `libbluetooth.so` byte patch |
| [`P17_vendor/`](P17_vendor/) | P17 | `vendor` | the `fstab.exynos9820` lines |
| [`P18_boot/`](P18_boot/) | P18 | `boot` | the kernel commits, the `boot.img` offsets |
| [`P19_knox/`](P19_knox/) | P19 | `system` | `.patch` files: `knoxsdk.jar`, `samsungkeystoreutils.jar` and `services.jar` (smali), the `build.prop` line (Inspired by [KnoxPatch](https://github.com/salvogiangri/KnoxPatch)) |
| [`P20_art/`](P20_art/) | P20 | `system` | the jars of the ART boot image and the compile commands |
| [`P21_sepolicy/`](P21_sepolicy/) | P21 | `vendor` | the SELinux rule for ecryptfs |

## All patches

| # | Image | What it changes |
| --- | --- | --- |
| P01 | `boot` | the A12 kernel, with the Android 10 version in its header and no signature block; A12 `dtb`/`dtbo`; unsigned `vbmeta` |
| P02 | `system` | adb on at boot |
| P03 | `system`, `vendor` | init no longer waits for the TEE daemons to report ready (undone by P13) |
| P04 | `vendor` | the A12 TEE client: `tzdaemon`, `libteecl`, the A12 trusted apps; the Q keymaster trusted app kept |
| P05 | `vendor` | `/dev/tziwshmem` gets owner and mode |
| P06 | `vendor` | USB default `mtp,adb` |
| P07 | `vendor` | Wi-Fi: the A12 firmware files and `macloader` |
| P08 | `vendor` | camera: the A12 firmware, camera HAL and the libraries under it, a shim for two missing functions, labels for `/dev/caminfo*` |
| P09 | `vendor` | lock screen PIN, pattern and password: the Q gatekeeper trusted app |
| P10 | `system` | face unlock and the framework TEE users: the A12 `libteecl` |
| P11 | `vendor` | TIMA, attestation and FIVE: the Q trusted apps the A12 set does not have |
| P12 | `vendor` | device root key: the Q SKM trusted app |
| P13 | `system`, `vendor` | init waits for the TEE daemons again (`teegris_v3.rc` back to stock) |
| P14 | `vendor` | VaultKeeper: the Q VaultKeeper trusted app |
| P15 | `system` | not used: Bluetooth through VaultKeeper does not work on this phone; not in the build |
| P16 | `system` | Bluetooth: paired devices are kept after a reboot; link keys are stored without secure storage, as in AOSP |
| P17 | `vendor` | `/data`, `/keydata`, `/keyrefuge` without encryption |
| P18 | `boot` | the RayCore kernel (KernelSU-Next, SUSFS) in the P01 boot image |
| P19 | `system` | Knox: Samsung Health sees no Knox API level; Secure Folder passes its key check |
| P20 | `system` | the ART boot image compiled again for the jars of P19 |
| P21 | `vendor` | ecryptfs (Secure Folder storage) keeps the SELinux labels of its files |
