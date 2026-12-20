#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 RayShocker
#
# Project O2.5 build.
#   sudo bash tools/build.sh Q_DIR A12_DIR IMAGE OUT_DIR
# Q_DIR    G973FXXS9DTK9:  system.raw.img  vendor.raw.img  vbmeta.img[.lz4]
# A12_DIR  G973FXXSGHWC1:  system.raw.img  vendor.raw.img  boot.img[.lz4]  dt.img[.lz4]  dtbo.img[.lz4]
# IMAGE    RayCore kernel, branch o2.5: arch/arm64/boot/Image
# OUT_DIR  new folder:     boot.img dt.img dtbo.img vbmeta.img system.img vendor.img
# CC=...             cross compiler for the shim (default arm-linux-gnueabi-gcc)
# ALLOW_SHIM_SHA=1   accept a libcamshm.so with another sha256 (other gcc version)
set -u -o pipefail
T=$(cd "$(dirname "$0")" && pwd)
R=$(dirname "$T")
if [ $# != 4 ]; then sed -n '5,12p' "$0"; exit 1; fi
Q=$(realpath "$1"); A=$(realpath "$2"); K=$(realpath "$3"); O=$(realpath -m "$4")
M=$O/mnt; W=$O/work
CC=${CC:-arm-linux-gnueabi-gcc}

Q_SYSTEM=813eaeb54b92c465e963313f3684d7cd41d12bd667057b71cf9564c0a3760f2f
Q_VENDOR=ce25c18284f6bb5cd0db00877ce9a456b7292da5b885afa2076b42724b14613e
Q_VBMETA=9df17cf41457d976430e675951a3de8bb4c439f0bd120f942c4510e462ce4480
A_SYSTEM=496cd34302f09968e3b8c3b10fe8d13dce214b4e884801542f1b6f0386e22882
A_VENDOR=84cecf16ba26a571b5d1321820e08573973aa18241eb46e121239253b9007ef0
A_BOOT=dcab06a8dab406850ae59567b0f54a3e76ab5c5dd69de5aa5c80af18e10d1e50
A_DT=dc2c1b5f4b95cbb901310c6028b1111ef6f0e6b8d494528f0df269821bb07d40
A_DTBO=72995e30668097dc6874a22f0c59a5c1d9541ee2781a12bffb61eeacccf794e7
OUT_BOOT=4d27b63ee1c2d4d3e61e81f8b4f2ec459a5460752b8cea657a44fb1cc2b51736
OUT_VBMETA=ab385dc4b79067728a2895f94bd5fdd4564d319ea7245fa0af5599378c8e65fa
SHIM_SHA=fea09809b298d8d1e8e3820288c864fe068fa3b756ce01b88de82935eeb8ba25

MNT=()
cleanup() { local i; for ((i=${#MNT[@]}-1; i>=0; i--)); do umount "${MNT[i]}" 2>/dev/null; done; MNT=(); }
die() { echo; echo "STOP: $*"; cleanup; exit 1; }
trap cleanup EXIT
mnt() { mkdir -p "$2" && mount -o "$3" "$1" "$2" || die "mount $1"; MNT+=("$2"); }
umnt() { sync; umount "$1" || die "umount $1"; unset 'MNT[${#MNT[@]}-1]'; }
rc0() { local l; l=$(findmnt -no SOURCE "$1" | xargs basename); [ -e "/sys/fs/ext4/$l/reserved_clusters" ] && echo 0 > "/sys/fs/ext4/$l/reserved_clusters"; }
sha() { sha256sum < "$1" | cut -c1-64; }
lbl() { getfattr --absolute-names -n security.selinux --only-values "$1" 2>/dev/null | tr -d '\0'; }
meta() { printf '%04o %s %s' "$((8#$(stat -c %a "$1")))" "$(stat -c %u:%g "$1")" "$(lbl "$1")"; }
fedit() { python3 -I "$T/fedit.py" "$@" || die "edit $1"; }
put() { # put DST SRC LABEL: new file, 0644 0:0
  rm -f "$1" && cp "$2" "$1" && chown 0:0 "$1" && chmod 0644 "$1" && setfattr -n security.selinux -v "$3" "$1" || die "put $1"
}
pick() { # pick VAR DIR SHA NAME...
  local v=$1 d=$2 h=$3 n f; shift 3
  for n in "$@"; do
    f=$d/$n; [ -f "$f" ] || continue
    case $n in *.lz4) lz4 -dqf "$f" "$O/in/${n%.lz4}" || die "lz4 $f"; f=$O/in/${n%.lz4};; esac
    if [ "$(sha "$f")" = "$h" ]; then printf -v "$v" %s "$f"; echo "   OK  $f"; return 0; fi
    echo "   sha256 differs: $f"
  done
  die "no file with sha256 $h in $d ($*)"
}
check_inv() { # check_inv ROOT INVENTORY
  local p s h m o l n=0
  while read -r p s h m o l; do
    case "$p" in ''|\#*) continue;; esac
    [ -f "$1/$p" ] || die "missing $p"
    [ "$(stat -c %s "$1/$p") $(sha "$1/$p") $(meta "$1/$p")" = "$s $h $m $o $l" ] || die "$p: $(stat -c %s "$1/$p") $(sha "$1/$p") $(meta "$1/$p")"
    n=$((n+1))
  done < "$2"
  echo "   OK  $n files match $(basename "$2")"
}
fsck() { e2fsck -fn "$1" > "$W/fsck.txt" 2>&1 || { cat "$W/fsck.txt"; die "e2fsck $1"; }; echo "   OK  e2fsck $(basename "$1")"; }

[ "$(id -u)" = 0 ] || die "run with sudo"
for c in e2fsck getfattr setfattr findmnt python3 lz4 patch "$CC" "${CC%gcc}strip"; do
  command -v "$c" > /dev/null || die "missing tool: $c"
done
[ ! -e "$O" ] || die "$O already exists"
mkdir -p "$O/in" "$M" "$W/shim/sysroot32" || die "mkdir $O"

echo "== 1/7 inputs (sha256)"
pick QS "$Q" "$Q_SYSTEM" system.raw.img system.img
pick QV "$Q" "$Q_VENDOR" vendor.raw.img vendor.img
pick QB "$Q" "$Q_VBMETA" vbmeta.img vbmeta.img.lz4
pick AS "$A" "$A_SYSTEM" system.raw.img system.img
pick AV "$A" "$A_VENDOR" vendor.raw.img vendor.img
pick AB "$A" "$A_BOOT" boot.img boot.img.lz4
pick AD "$A" "$A_DT" dt.img dt.img.lz4
pick AO "$A" "$A_DTBO" dtbo.img dtbo.img.lz4
[ -f "$K" ] || die "no kernel Image: $K"
echo "   OK  $K"

echo "== 2/7 boot (P01, P18), vbmeta (P01), dt, dtbo"
python3 -I - "$AB" "$W/boot_p01.img" "$OUT_BOOT" <<'EOF' || die "boot"
import hashlib, sys
d = bytearray(open(sys.argv[1], "rb").read())
if (d[44], d[47]) != (0x73, 0x18):
    sys.exit("unexpected os_version bytes")
d[44], d[47] = 0x4C, 0x14
d[45053952:] = bytes(len(d) - 45053952)
if hashlib.sha256(d).hexdigest() != sys.argv[3]:
    sys.exit("result sha256 differs")
open(sys.argv[2], "wb").write(d)
EOF
# P18
python3 -I - "$W/boot_p01.img" "$K" "$O/boot.img" <<'EOF' || die "P18 boot"
import hashlib, struct, sys
d = open(sys.argv[1], "rb").read()
k = open(sys.argv[2], "rb").read()
if d[:8] != b"ANDROID!" or struct.unpack_from("<III", d, 16) != (0, 0, 0) or struct.unpack_from("<II", d, 36) != (2048, 1):
    sys.exit("P01 boot.img header differs")
if len(k) < 64 or k[56:60] != b"ARM\x64":
    sys.exit("not an arm64 Image")
h = hashlib.sha1()
for part in (k, b"", b"", b""):
    h.update(part)
    h.update(struct.pack("<I", len(part)))
hdr = bytearray(d[:2048])
struct.pack_into("<I", hdr, 8, len(k))
hdr[576:608] = h.digest() + bytes(12)
out = bytes(hdr) + k + bytes(-len(k) % 2048)
if len(out) > len(d):
    sys.exit("kernel too large")
open(sys.argv[3], "wb").write(out.ljust(len(d), b"\0"))
EOF
python3 -I "$T/make_min_vbmeta.py" "$QB" "$O/vbmeta.img" v2 > /dev/null || die "vbmeta"
[ "$(sha "$O/vbmeta.img")" = "$OUT_VBMETA" ] || die "vbmeta sha256 differs"
cp "$AD" "$O/dt.img" && cp "$AO" "$O/dtbo.img" || die "dt, dtbo"
echo "   OK  boot.img vbmeta.img dt.img dtbo.img"

echo "== 3/7 system: P02, P10, P16"
cp "$QS" "$O/system.img" || die "cp system"
mnt "$O/system.img" "$M/s" loop; rc0 "$M/s"
mnt "$AS" "$M/as" loop,ro
S=$M/s
# P02
fedit "$S/system/etc/prop.default" 801c2556bdd6892b6adb8842edac44632918f7e16927ebe1c9260cfe79e20459 055ea9a7b820cea0f11fa87ef24873ffbadf9976bb1216e8d9832452ceec467f \
  rep 'ro.adb.secure=1\n' 'ro.adb.secure=0\n' rep 'persist.sys.usb.config=none\n' 'persist.sys.usb.config=adb\n\n'
# P10
for p in system/lib/libteecl.so system/lib64/libteecl.so; do put "$S/$p" "$M/as/$p" u:object_r:system_lib_file:s0; done
# P16
python3 -I - "$S/system/lib64/libbluetooth.so" <<'EOF' || die "P16 libbluetooth.so"
import hashlib, sys
d = bytearray(open(sys.argv[1], "rb").read())
if hashlib.sha256(d).hexdigest() != "5cd18b8047ebaf6eb89bfe472ea97e89ebb819356f2d841f74f627a6e850f532":
    sys.exit("source sha256 differs")
if d[0x2b40d8:0x2b40dc] != bytes.fromhex("f5030032"):
    sys.exit("bytes at 0x2b40d8 differ")
d[0x2b40d8:0x2b40dc] = bytes.fromhex("f5031f2a")
if hashlib.sha256(d).hexdigest() != "65fb79b89577b8f02d2e2ee0b13ec815c61859b082353f34eb31e646f579f4d0":
    sys.exit("result sha256 differs")
with open(sys.argv[1], "r+b") as f:
    f.seek(0x2b40d8)
    f.write(d[0x2b40d8:0x2b40dc])
EOF
# shim link libraries
cp "$S/system/lib/bootstrap/libc.so" "$W/shim/sysroot32/libc.so" && cp "$S/system/lib/vndk-sp-29/libcutils.so" "$W/shim/sysroot32/libcutils.so" || die "sysroot"
check_inv "$S" "$R/inventory/system.txt"
umnt "$M/as"; umnt "$S"
fsck "$O/system.img"

echo "== 4/7 shim libcamshm.so (P08)"
(cd "$W" && patch -s -p1 < "$R/patches/P08_camera/libcamshm.patch") || die "patch libcamshm"
"$CC" -O2 -fPIC -shared -nostdlib -ffreestanding -fno-stack-protector -march=armv7-a -mthumb -Wall -Wextra \
  -Wl,-soname,libcamshm.so -Wl,--hash-style=both -Wl,-z,noexecstack -Wl,-z,relro -Wl,-z,now \
  -Wl,-z,max-page-size=4096 -Wl,--no-undefined -Wl,--build-id=none \
  -o "$W/shim/libcamshm.so" "$W/shim/libcamshm.c" -L"$W/shim/sysroot32" -Wl,--no-as-needed -l:libcutils.so -l:libc.so || die "compile shim"
"${CC%gcc}strip" --strip-unneeded "$W/shim/libcamshm.so" || die "strip shim"
if [ "$(sha "$W/shim/libcamshm.so")" = "$SHIM_SHA" ]; then echo "   OK  libcamshm.so"
elif [ "${ALLOW_SHIM_SHA:-0}" = 1 ]; then echo "   WARN libcamshm.so sha256 $(sha "$W/shim/libcamshm.so")"
else die "libcamshm.so sha256 $(sha "$W/shim/libcamshm.so"), expected $SHIM_SHA (ALLOW_SHIM_SHA=1 to accept)"; fi

echo "== 5/7 vendor: P04 - P17, P21"
cp "$QV" "$O/vendor.img" || die "cp vendor"
mnt "$O/vendor.img" "$M/v" loop; rc0 "$M/v"
mnt "$AV" "$M/av" loop,ro
mnt "$QV" "$M/qv" loop,ro
V=$M/v; AVM=$M/av; QVM=$M/qv
# P04
KEEP=00000000-0000-0000-0000-4b45594d5354_vendor
mkdir "$V/.o25_keep" && mv "$V/tee/$KEEP" "$V/.o25_keep/" || die "P04 keep"
for f in bin/tzdaemon lib/libteecl.so lib64/libteecl.so; do cp -a "$AVM/$f" "$V/$f" || die "P04 $f"; done
find "$V/tee" -mindepth 1 -depth -delete || die "P04 empty tee"
cp -a "$AVM/tee/." "$V/tee/" || die "P04 tee"
mv "$V/.o25_keep/$KEEP" "$V/tee/" && rmdir "$V/.o25_keep" || die "P04 restore"
# P05
fedit "$V/ueventd.rc" 9ad11213dc071eec5c3d35dda8cdec0cefb04911276ff1f7e14bd99a0af276aa 438925c59592200550c7f9593902cc35dadf2dbbcc0557eb04ac2130703cdd85 \
  after '/dev/tziwsock ' '/dev/tziwshmem          0660   system     system\n'
# P06
fedit "$V/default.prop" cf77ee874975b485d7d6fa9476f2fd451e93c4aca5a9b29acd847d15f01c9401 300427c2991bb9b2e106c08b7e043cff36962261568c2f14ca835177400a9513 \
  rep 'persist.sys.usb.config=mtp,conn_gadget' 'persist.sys.usb.config=mtp,adb\n#fallbk'
# P07
for f in bcmdhd_clm.blob bcmdhd_mfg.bin_b1 bcmdhd_mon.bin_b1 bcmdhd_sta.bin_b1 \
  nvram.txt_1rh_es11_b0 nvram.txt_1rh_es12_b0 nvram.txt_1rh_es13_b0 nvram.txt_1rh_es43_b1 nvram.txt_CS01_semco_b1 \
  nvram.txt_ES00_semco_b0 nvram.txt_ES01_semco_b0 nvram.txt_ES02_semco_b0 nvram.txt_ES03_semco_b0; do
  [ ! -e "$V/firmware/$f" ] || die "P07 $f exists"
  put "$V/firmware/$f" "$AVM/firmware/$f" u:object_r:vendor_firmware_file:s0
done
rm -f "$V/bin/hw/macloader" && cp -a "$AVM/bin/hw/macloader" "$V/bin/hw/macloader" || die "P07 macloader"
# P08
for f in fimc_is_lib.bin fimc_is_rta.bin setfile_2l4.bin setfile_3j1.bin setfile_3m3.bin setfile_3p9.bin setfile_4ha.bin; do
  cat "$AVM/firmware/$f" > "$V/firmware/$f" || die "P08 $f"
done
python3 -I - "$AVM/lib/libexynoscamera3.so" "$W/libexynoscamera3.so" <<'EOF' || die "P08 libexynoscamera3.so"
import hashlib, sys
d = bytearray(open(sys.argv[1], "rb").read())
if hashlib.sha256(d).hexdigest() != "566f5f0662394bf3f92fc12625ef43509dc0e431ef327c656d0372abdc122f5d":
    sys.exit("source sha256 differs")
if d.count(b"libcutils.so") != 1 or d[385068:385080] != b"libcutils.so":
    sys.exit("libcutils.so not found once at 385068")
d[385068:385080] = b"libcamshm.so"
if hashlib.sha256(d).hexdigest() != "f040bf2e14edfefbdb31e9075881005fc965331096cfc0c485ecafbfc5f55561":
    sys.exit("result sha256 differs")
open(sys.argv[2], "wb").write(d)
EOF
put "$V/lib/hw/camera.exynos9820.so" "$AVM/lib/hw/camera.exynos9820.so" u:object_r:vendor_file:s0
put "$V/lib/libexynoscamera3.so" "$W/libexynoscamera3.so" u:object_r:vendor_file:s0
put "$V/lib/libhwjpeg.so" "$AVM/lib/libhwjpeg.so" u:object_r:vendor_file:s0
put "$V/lib/libsecril-client.so" "$AVM/lib/libsecril-client.so" u:object_r:vendor_file:s0
put "$V/lib/libcamshm.so" "$W/shim/libcamshm.so" u:object_r:vendor_file:s0
fedit "$V/etc/selinux/vendor_file_contexts" ea083572a1e90d88a0eade23b716132890e8c3d2dfabb9279ba07c2b94f0fec6 1b9bd09fd70007dc40f6f28a6539671b07706fc29ea218d67ba6568069f894e7 \
  append '/dev/caminfo\t\tu:object_r:stitch_device:s0\n/dev/caminfo_sec2lsi\t\tu:object_r:stitch_device:s0\n'
# P09, P11, P12, P14
for u in 474154454b45 00535453540c 00000000dead 000046495645 000000534b4d 564c544b5052; do
  f=tee/00000000-0000-0000-0000-$u
  rm -f "$V/$f" && cp -a "$QVM/$f" "$V/$f" || die "Q TA $u"
done
# P17
python3 -I - "$V/etc/fstab.exynos9820" <<'EOF' || die "P17 fstab"
import hashlib, sys
d = open(sys.argv[1], "rb").read()
if hashlib.sha256(d).hexdigest() != "72657f347400d2d7e850b58add65f21e6de10b0fc8f115cc39a0eb7c59016d98":
    sys.exit("source sha256 differs")
d = b"\n".join(l.replace(b",fileencryption=ice", b"") + b" " * 19 if b",fileencryption=ice" in l else l for l in d.split(b"\n"))
if hashlib.sha256(d).hexdigest() != "07e838f7f50554ef6423611b704128681874e17b932798c6c16307836e18f9c3":
    sys.exit("result sha256 differs")
with open(sys.argv[1], "r+b") as f:
    f.write(d)
EOF
# P21
python3 -I - "$V/etc/selinux" <<'EOF' || die "P21 sepolicy"
import hashlib, sys
def cil(d):
    return d + b"\n(fsuse xattr ecryptfs (u object_r labeledfs ((s0) (s0))))\n"
def policy(d):
    if d[0xabaf4] != 0x12:
        sys.exit("byte at 0xabaf4 differs")
    rule = bytes.fromhex("0800000065637279707466730100000001000000f9000000010000000100000040000000000000000000000001000000")
    return d[:0xabaf4] + b"\x13" + d[0xabaf5:0xabb29] + rule + d[0xabb29:]
todo = []
for name, edit, before, after in (
        ("vendor_sepolicy.cil", cil, "88029fbc98b65d8f41e7e020cda1caacc45ddfa5b05c6180102bf9e685a80496", "192d251b847777700c805dfd5a3552b8d3f6ca8860d77ef5838b3ec58315d993"),
        ("precompiled_sepolicy", policy, "39ed8de955bd025e0c230a9d4f785c74281d7ce4cfb41e4d95545fab2914dbc2", "654459df7cdce19f202fb04260056975e676e18ea63cee3c5dc752d8472c0b6a")):
    path = sys.argv[1] + "/" + name
    d = open(path, "rb").read()
    if hashlib.sha256(d).hexdigest() != before:
        sys.exit(name + ": source sha256 differs")
    d = edit(d)
    if hashlib.sha256(d).hexdigest() != after:
        sys.exit(name + ": result sha256 differs")
    todo.append((path, d))
for path, d in todo:
    with open(path, "r+b") as f:
        f.write(d)
EOF
check_inv "$V" "$R/inventory/vendor.txt"
umnt "$QVM"; umnt "$AVM"; umnt "$V"
fsck "$O/vendor.img"

echo "== 6/7 owner"
[ -n "${SUDO_UID:-}" ] && chown -R "$SUDO_UID:$SUDO_GID" "$O"
echo "   OK"

echo "== 7/7 done"
for f in boot dt dtbo vbmeta system vendor; do echo "   $(sha "$O/$f.img")  $f.img"; done
echo "   boot.img sha256 depends on the kernel build"
echo "   system.img and vendor.img sha256 differ on every build; check them with tools/verify.sh"
