# P18: boot, RayCore kernel (test 2026-12-20)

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
branch      o2.5-ecryptfs
commit      6e88ce20c1f98a55a1347f718ffecbe4efaca8ca
base        06a5ecc17393e917d411093620b5c6d7407ccac9 (branch o2.5)
config      yurom/configs/SM-G973F_O25.config + arch/arm64/configs/ksu.config
```

```
4a584a8ba058dd2b902ba1ef3a7e8c7f679db8c9  drivers/cpufreq/Kconfig, kernel/sched/ems/freqvar_tune.c, yurom/configs/SM-G973F_O25.config
09ee0387a0d78a0404ead1e8e7e71493ee718b47  KernelSU-Next/kernel/selinux/selinux.c
710b3809edb96cd48c363473668f038dd6ee64e7  drivers/samsung/debug/sec_bootstat.c
cf637f14bcc282759656d5da758eeb1fa74b56c6  drivers/misc/tzdev/tz_iwsock.c, drivers/misc/tzdev/tz_kthread_pool_notifier.c, drivers/misc/tzdev/tz_kthread_pool_smpboot.c
b53a11818bd2689546742c44f33ee88505e1df0f  drivers/input/input_booster_lsi.c
b52fdf7dd22e5f2f71cbb2b024e2dd70290ad6e6  kernel/sched/fair.c
a7e9cefcc28fdf3f2d3f24b4bcd5691b4cc7f1d4  KernelSU-Next/kernel/hook/setuid_hook.c
837710508cc298ee221d87466e1e6d3bcebf8412  include/linux/susfs.h
8051acbf0c8c773e6f92efd09df50b61d173a5d5  drivers/input/input_booster.c
569f8b95747c55c351b134331ad94fac9fc613ff  yurom/configs/SM-G973F_O25.config
86a4099bcae22c2927ebf14a5bcb14f25f0b4e99  fs/devpts/inode.c.bak, KernelSU-Next/kernel/hook/setuid_hook.c.bak2
0b0bcf364c23c4f07f1a6426f76b7b9f537f75a7  fs/read_write.c
46b3a709b7dce53defd06245cbc694620a4cc8af  scripts/mod/modpost.c
3afa03140c0ef3d90f1d5160834318a605b75fde  KernelSU-Next/kernel/runtime/ksud_integration.c, fs/read_write.c
e77701958c2939a5d193e1a3282119f4ca03f0a6  fs/ecryptfs/, yurom/configs/SM-G973F_O25.config
6e88ce20c1f98a55a1347f718ffecbe4efaca8ca  fs/ecryptfs/keystore.c
```

```
Image     53375000  add405242f74244b0caf5de1a2012a001457c3b684fb750983b9938035ade0cc
boot.img  57671680  7a79a45757df943f115f9c8c21ccf8dc0bd97060e3dff2f64ae477c9c363fdb9
```
