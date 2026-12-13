# P08: camera (test 2026-12-13)

## `/vendor`: files replaced with S10 G973FXXSGHWC1 `/vendor`

```
firmware/fimc_is_lib.bin     4432944  08e54ac3817b4c9d4851a90a7b3ac3e5b30ba98378c217ce8ea51db0ff98f1db  0644 0:0 u:object_r:vendor_firmware_file:s0
firmware/fimc_is_rta.bin     3986368  c3442f4b5b38de67a3ac553de8d28fa9cbdaaf829783d3943dc40976eb4aa249  0644 0:0 u:object_r:vendor_firmware_file:s0
firmware/setfile_2l4.bin     4080120  876638f09d7ec4ad4ca695d7219267f236c9ea832252fd93296724c176a6b0f3  0644 0:0 u:object_r:vendor_firmware_file:s0
firmware/setfile_3j1.bin     3944440  4e68f97def312d9b4827d9eab3c3a10f2d476ed4aa76a9c42d4b7b84ef571bb9  0644 0:0 u:object_r:vendor_firmware_file:s0
firmware/setfile_3m3.bin     2858784  92c4bf1c197215d9a870e27051c04ff677c58dafc530355ecff69b85fddac1cd  0644 0:0 u:object_r:vendor_firmware_file:s0
firmware/setfile_3p9.bin     3265896  6e774bc773833d49046d3d3cb750181a990fb10ea76654d8b87501b23e1883fd  0644 0:0 u:object_r:vendor_firmware_file:s0
firmware/setfile_4ha.bin     3944440  4e68f97def312d9b4827d9eab3c3a10f2d476ed4aa76a9c42d4b7b84ef571bb9  0644 0:0 u:object_r:vendor_firmware_file:s0
lib/hw/camera.exynos9820.so    27448  0364a7f4399ea2325e48205519849335d42ff91ea358a4ad29ac18af5f94b614  0644 0:0 u:object_r:vendor_file:s0
lib/libexynoscamera3.so      1870260  f040bf2e14edfefbdb31e9075881005fc965331096cfc0c485ecafbfc5f55561  0644 0:0 u:object_r:vendor_file:s0
lib/libhwjpeg.so               58088  cba7e6d39422768da1e10dc1e6af59cbc1ad3c7f1ff96bc861139ac7acac1905  0644 0:0 u:object_r:vendor_file:s0
```

## `/vendor`: files added from S10 G973FXXSGHWC1 `/vendor`

```
lib/libsecril-client.so  25200  b682358768c7973a7c6ca2a0f6218fa5dc1498c212a1f079e8b68f32271d37b8  0644 0:0 u:object_r:vendor_file:s0
```

## `/vendor`: files added

```
lib/libcamshm.so  4900  fea09809b298d8d1e8e3820288c864fe068fa3b756ce01b88de82935eeb8ba25  0644 0:0 u:object_r:vendor_file:s0
```

## `/vendor/lib/libexynoscamera3.so` from S10 G973FXXSGHWC1 `/vendor`

```
sha256 before  566f5f0662394bf3f92fc12625ef43509dc0e431ef327c656d0372abdc122f5d
0x5e02c        "libcutils.so" -> "libcamshm.so"
sha256 after   f040bf2e14edfefbdb31e9075881005fc965331096cfc0c485ecafbfc5f55561
```

## `/vendor/etc/selinux/vendor_file_contexts`

```diff
--- a/vendor/etc/selinux/vendor_file_contexts
+++ b/vendor/etc/selinux/vendor_file_contexts
@@ -1369,3 +1369,5 @@
 /sys/firmware/devicetree/base/soc/i2c@a8c000/touchscreen@48/sync-reportrate-120		u:object_r:sysfs_sec_touchscreen:s0
 /sys/devices/platform/soc/890000\.i2c/i2c-0/0-0066/max77705-usbc/typec/port0/power_role		u:object_r:sysfs_ss_writable:s0
 /sys/devices/platform/14360000\.hsi2c/i2c-15/15-0066/max77705-usbc/dual_role_usb/otg_default/data_role		u:object_r:sysfs_usb:s0
+/dev/caminfo		u:object_r:stitch_device:s0
+/dev/caminfo_sec2lsi		u:object_r:stitch_device:s0
```
