# P01: boot and vbmeta (test 2026-12-13)

## `boot.img` from S10 G973FXXSGHWC1

```
sha256 before  dcab06a8dab406850ae59567b0f54a3e76ab5c5dd69de5aa5c80af18e10d1e50
0x2c           73 -> 4c
0x2f           18 -> 14
0x2af7800-0x36fffff  -> 00
sha256 after   4d27b63ee1c2d4d3e61e81f8b4f2ec459a5460752b8cea657a44fb1cc2b51736
```

## `vbmeta.img`

```
algorithm       0
flags           1
rollback_index  0
property        com.android.build.boot.os_version=10
property        com.android.build.boot.security_patch=2020-12-01
property        com.android.build.system.os_version=10
property        com.android.build.system.security_patch=2020-12-01
property        com.android.build.vendor.os_version=10
property        com.android.build.vendor.security_patch=2020-12-01
kernel_cmdline  flags=1  from G973FXXS9DTK9 vbmeta.img
kernel_cmdline  flags=2  root=PARTUUID=$(ANDROID_SYSTEM_PARTUUID)
sha256          ab385dc4b79067728a2895f94bd5fdd4564d319ea7245fa0af5599378c8e65fa
```

## `dtb.img`, `dtbo.img` from S10 G973FXXSGHWC1

```
dtb.img   dc2c1b5f4b95cbb901310c6028b1111ef6f0e6b8d494528f0df269821bb07d40
dtbo.img  72995e30668097dc6874a22f0c59a5c1d9541ee2781a12bffb61eeacccf794e7
```
