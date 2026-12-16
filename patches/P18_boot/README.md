# P18: boot, RayCore kernel (test 2026-12-16)

## kernel source

```
repository  https://github.com/RayShocker/kernel_samsung_exynos9820_ryune
branch      o2.5
commit      1de6e3255087a58e76ea58fcaf08eca1e0717c6a
base        5ba80a2b7ac1f5f77c7d5172828305e9c78e7d33 (branch ryunerom-oneui5.1)
config      yurom/configs/SM-G973F_O25.config + arch/arm64/configs/ksu.config
```

## kernel commits on the base

```
08618672b7f009c3ca3672627ba7aa8d57adf078  fs/proc/cmdline.c
df2cae1fd7924c5aa33f6d083e2b3f4d402ea6ca  yurom/configs/SM-G973F_O25.config
1de6e3255087a58e76ea58fcaf08eca1e0717c6a  drivers/soc/samsung/debug/exynos-ehld.c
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
Image     52981784  1b332371386f6b8bed020094eaa87ff0a94cd958175a32da060a1c0f488739da
boot.img  57671680  98211e84ef00887462111b516dc9bc00393e2a081854467f03ffa82e4c4946f4
```
