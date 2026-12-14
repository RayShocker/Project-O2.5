#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 RayShocker
#
#   sudo bash tools/verify.sh STOCK.img BUILT.img INVENTORY   files changed from stock = inventory
#   sudo bash tools/verify.sh REF.img BUILT.img               same files, dirs, links, modes, owners, xattrs
set -u -o pipefail
T=$(cd "$(dirname "$0")" && pwd)
if [ $# != 2 ] && [ $# != 3 ]; then sed -n '5,6p' "$0"; exit 1; fi
[ "$(id -u)" = 0 ] || { echo "run with sudo"; exit 1; }
W=$(mktemp -d) || exit 1
cleanup() { umount "$W/b" 2>/dev/null; umount "$W/a" 2>/dev/null; }
trap cleanup EXIT
mkdir "$W/a" "$W/b" || exit 1
mount -o loop,ro "$1" "$W/a" || exit 1
mount -o loop,ro "$2" "$W/b" || exit 1
echo "scan $1"; python3 -I "$T/manifest.py" scan "$W/a" > "$W/a.txt" || exit 1
echo "scan $2"; python3 -I "$T/manifest.py" scan "$W/b" > "$W/b.txt" || exit 1
cleanup
python3 -I "$T/manifest.py" compare "$W/a.txt" "$W/b.txt" ${3:+"$3"}
