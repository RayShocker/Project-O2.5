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

## Build

```
git clone https://github.com/RayShocker/Project-O2.5.git
cd Project-O2.5
sudo bash tools/build.sh ~/o25/q ~/o25/a12 ~/o25/out
```

## Verify

```
sudo bash tools/verify.sh ~/o25/q/system.raw.img ~/o25/out/system.img inventory/system.txt
sudo bash tools/verify.sh ~/o25/q/vendor.raw.img ~/o25/out/vendor.img inventory/vendor.txt
```

## Output

| File | Patches | sha256 |
| --- | --- | --- |
| `boot.img` | P01 | `4d27b63ee1c2d4d3e61e81f8b4f2ec459a5460752b8cea657a44fb1cc2b51736` |
| `vbmeta.img` | P01 | `ab385dc4b79067728a2895f94bd5fdd4564d319ea7245fa0af5599378c8e65fa` |
| `dt.img` | P01 (A12 stock) | `dc2c1b5f4b95cbb901310c6028b1111ef6f0e6b8d494528f0df269821bb07d40` |
| `dtbo.img` | P01 (A12 stock) | `72995e30668097dc6874a22f0c59a5c1d9541ee2781a12bffb61eeacccf794e7` |
| `system.img` | P02, P10, P16 | per file: `inventory/system.txt` |
| `vendor.img` | P04 – P12, P14 | per file: `inventory/vendor.txt` |
| `product` | none | stock `G973FXXS9DTK9` CSC |

## Kernel source

Stock Android 12 kernel, unchanged code: Samsung Open Source Release Center, `SM-G973F`, `G973FXXSGHWC1`.

## Licenses

| Part | License |
| --- | --- |
| patches, shim, tools, docs | GPL-3.0-or-later, [LICENSE](LICENSE) |
| Samsung firmware files, and the Samsung lines and bytes quoted in the patches | not included or quoted only, Samsung's terms |
