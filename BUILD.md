# Build

Linux PC (Ubuntu or WSL2), about 20 GB free.

## Tools

```
sudo apt install lz4 android-sdk-libsparse-utils e2fsprogs attr python3 patch gcc-arm-linux-gnueabi
```

## Firmware

| Firmware | Files used |
| --- | --- |
| SM-G973F `G973FXXS9DTK9` (Android 10), AP | `system`, `vendor`, `vbmeta` |
| SM-G973F `G973FXXSGHWC1` (Android 12), AP | `system`, `vendor`, `boot`, `dt`, `dtbo` |

## Extract

```
mkdir -p ~/o25/q ~/o25/a12
tar -xf AP_G973FXXS9DTK9_*.tar.md5 -C ~/o25/q system.img.lz4 vendor.img.lz4 vbmeta.img.lz4
tar -xf AP_G973FXXSGHWC1_*.tar.md5 -C ~/o25/a12 system.img.lz4 vendor.img.lz4 boot.img.lz4 dt.img.lz4 dtbo.img.lz4
for d in ~/o25/q ~/o25/a12; do
  lz4 -dq $d/system.img.lz4 $d/system.img && simg2img $d/system.img $d/system.raw.img
  lz4 -dq $d/vendor.img.lz4 $d/vendor.img && simg2img $d/vendor.img $d/vendor.raw.img
done
sha256sum ~/o25/q/*.raw.img ~/o25/a12/*.raw.img
```

```
813eaeb54b92c465e963313f3684d7cd41d12bd667057b71cf9564c0a3760f2f  q/system.raw.img
ce25c18284f6bb5cd0db00877ce9a456b7292da5b885afa2076b42724b14613e  q/vendor.raw.img
496cd34302f09968e3b8c3b10fe8d13dce214b4e884801542f1b6f0386e22882  a12/system.raw.img
84cecf16ba26a571b5d1321820e08573973aa18241eb46e121239253b9007ef0  a12/vendor.raw.img
```

## Kernel

Compiler: Android clang `clang-r547379` (AOSP prebuilts).
Rust: `rustc` 1.99.1 through `rustup`, with the `rust-src` component; `cargo` on `PATH`.

```
git clone -b o2.5 https://github.com/RayShocker/kernel_samsung_exynos9820.git ~/o25/kernel
cd ~/o25/kernel
git checkout cba83ec528db97ec1f9c903116b6ed41d433092d
export PATH=/path/to/clang-r547379/bin:$PATH
rustup component add rust-src
mkdir -p ~/o25/kout
cp yurom/configs/SM-G973F_O25.config ~/o25/kout/base.config
ARCH=arm64 ./scripts/kconfig/merge_config.sh -m -O ~/o25/kout ~/o25/kout/base.config arch/arm64/configs/ksu.config
make ARCH=arm64 O=~/o25/kout LLVM=1 LLVM_IAS=1 olddefconfig
make ARCH=arm64 O=~/o25/kout LLVM=1 LLVM_IAS=1 -j$(nproc)
```

Experimental kernel, needed for Secure Folder: the same steps with `git checkout 6e88ce20c1f98a55a1347f718ffecbe4efaca8ca` (branch `o2.5-ecryptfs`).

## Build

```
git clone https://github.com/RayShocker/Project-O2.5.git
cd Project-O2.5
sudo bash tools/build.sh ~/o25/q ~/o25/a12 ~/o25/kout/arch/arm64/boot/Image ~/o25/out
```

## Verify

```
sudo bash tools/verify.sh ~/o25/q/system.raw.img ~/o25/out/system.img inventory/system.txt
sudo bash tools/verify.sh ~/o25/q/vendor.raw.img ~/o25/out/vendor.img inventory/vendor.txt
```

## Output

| File | Patches | sha256 |
| --- | --- | --- |
| `boot.img` | P01, P18 | depends on the kernel build ([P18](patches/P18_boot/)) |
| `vbmeta.img` | P01 | `ab385dc4b79067728a2895f94bd5fdd4564d319ea7245fa0af5599378c8e65fa` |
| `dt.img` | P01 (A12 stock) | `dc2c1b5f4b95cbb901310c6028b1111ef6f0e6b8d494528f0df269821bb07d40` |
| `dtbo.img` | P01 (A12 stock) | `72995e30668097dc6874a22f0c59a5c1d9541ee2781a12bffb61eeacccf794e7` |
| `system.img` | P02, P10, P16 | per file: `inventory/system.txt` |
| `vendor.img` | P04 – P12, P14, P17, P21 | per file: `inventory/vendor.txt` |
| `product` | none | stock `G973FXXS9DTK9` CSC |

## Not in `tools/build.sh`

P19 and P20. They belong together: the boot image has to be compiled on the phone, with `dex2oat` of this Android version, for the patched jars. Secure Folder needs both, and the experimental kernel. Files: `inventory/system_p19_p20.txt`.

## Kernel source

RayCore: https://github.com/RayShocker/kernel_samsung_exynos9820, branch `o2.5`, commit `cba83ec528db97ec1f9c903116b6ed41d433092d`; experimental: branch `o2.5-ecryptfs`, commit `6e88ce20c1f98a55a1347f718ffecbe4efaca8ca`.

## Licenses

| Part | License |
| --- | --- |
| patches, shim, tools, docs | GPL-3.0-or-later, [LICENSE](LICENSE) |
| kernel (RayCore, KernelSU-Next, SUSFS) | see the kernel repository |
| Samsung firmware files, and the Samsung lines and bytes quoted in the patches | not included or quoted only, Samsung's terms |
