# P18: boot, RayCore kernel (test 2026-12-18)

## kernel source

```
repository  https://github.com/RayShocker/kernel_samsung_exynos9820
branch      o2.5
commit      cba83ec528db97ec1f9c903116b6ed41d433092d
base        5ba80a2b7ac1f5f77c7d5172828305e9c78e7d33 (branch ryunerom-oneui5.1)
config      yurom/configs/SM-G973F_O25.config + arch/arm64/configs/ksu.config
```

## kernel commits on the base

```
08618672b7f009c3ca3672627ba7aa8d57adf078  fs/proc/cmdline.c
df2cae1fd7924c5aa33f6d083e2b3f4d402ea6ca  yurom/configs/SM-G973F_O25.config
1de6e3255087a58e76ea58fcaf08eca1e0717c6a  drivers/soc/samsung/debug/exynos-ehld.c
cba83ec528db97ec1f9c903116b6ed41d433092d  fs/proc/Kconfig, fs/proc/Makefile, fs/proc/cmdline.c, rust/rycmdline/, yurom/configs/SM-G973F_O25.config
```

## `boot.img`: kernel in the P01 `boot.img`

```
sha256 before  4d27b63ee1c2d4d3e61e81f8b4f2ec459a5460752b8cea657a44fb1cc2b51736
0x8            kernel size
0x240          id
0x800          arch/arm64/boot/Image
```

## test build

```
Image     53243928  684fb4d7638efd6a26695a41f2c444d8a775042b0287b986312b9adfe3ec440d
boot.img  57671680  c0e54ba4b3f167c0967a5347114b81d172f405fea3f9b7c46417aef0f20a949e
```

## experimental kernel

```
repository  https://github.com/RayShocker/kernel_samsung_exynos9820
branch      o2.5-freqvar
commit      4a584a8ba058dd2b902ba1ef3a7e8c7f679db8c9
base        06a5ecc17393e917d411093620b5c6d7407ccac9 (branch o2.5)
config      yurom/configs/SM-G973F_O25.config + arch/arm64/configs/ksu.config
```

```
4a584a8ba058dd2b902ba1ef3a7e8c7f679db8c9  drivers/cpufreq/Kconfig, kernel/sched/ems/freqvar_tune.c, yurom/configs/SM-G973F_O25.config
```

```
Image     53243928  80791a07b99c7898f78595404d543de4d58470203e7ee23e787e17c50382eaf7
boot.img  57671680  b0e6e917b666129d0e87b40310c9654cb0e070040a246be315fff21e4e2cbd0c
```
