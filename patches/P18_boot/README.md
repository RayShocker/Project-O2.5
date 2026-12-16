# P18: boot, RayCore kernel (test 2026-12-16)

## kernel source

```
repository  https://github.com/RayShocker/kernel_samsung_exynos9820_ryune
branch      o2.5
commit      df2cae1fd7924c5aa33f6d083e2b3f4d402ea6ca
base        5ba80a2b7ac1f5f77c7d5172828305e9c78e7d33 (branch ryunerom-oneui5.1)
config      yurom/configs/SM-G973F_O25.config + arch/arm64/configs/ksu.config
```

## `yurom/configs/SM-G973F_O25.config` from `yurom/configs/SM-G973F.config`

```diff
-CONFIG_LOCALVERSION="-RayCore-KRNL-v2.0"
+CONFIG_LOCALVERSION="-RayCore-KRNL-v2.0-O2.5"
-# CONFIG_RT_GROUP_SCHED is not set
+CONFIG_RT_GROUP_SCHED=y
-CONFIG_ANDROID_BINDERFS=y
+# CONFIG_ANDROID_BINDERFS is not set
```

## `fs/proc/cmdline.c`

[`cmdline.patch`](cmdline.patch)

## `boot.img`: kernel in the P01 `boot.img`

```
sha256 before  4d27b63ee1c2d4d3e61e81f8b4f2ec459a5460752b8cea657a44fb1cc2b51736
0x8            kernel size
0x240          id
0x800          arch/arm64/boot/Image
```

## test build

```
Image     52981784  94e96deb9630b3a41760816530d0297754c57ea62106a35044a7719ba5bb251b
boot.img  57671680  17ec2c33b0699c68282c428d139022d0f48cd5bb6364fa619a6efb48c806b316
```
