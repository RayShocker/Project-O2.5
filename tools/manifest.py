#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 RayShocker
"""manifest.py scan ROOT > LIST
manifest.py compare A_LIST B_LIST [INVENTORY]

LIST line: path, kind (f d l o), mode, uid, gid, size, sha256 or link target, xattrs.
compare without INVENTORY: A and B must be equal.
compare with INVENTORY: every inventory file must match in B, and every file
that differs between A and B must be in the inventory."""
import hashlib
import os
import stat
import sys


def filesha(p):
    s = hashlib.sha256()
    with open(p, "rb") as f:
        for b in iter(lambda: f.read(1 << 20), b""):
            s.update(b)
    return s.hexdigest()


def xattrs(p):
    try:
        names = sorted(os.listxattr(p, follow_symlinks=False))
    except OSError:
        return "-"
    return ";".join("%s=%s" % (n, os.getxattr(p, n, follow_symlinks=False).hex()) for n in names) or "-"


def scan(root):
    stack = [""]
    while stack:
        rel = stack.pop()
        p = os.path.join(root, rel) if rel else root
        st = os.lstat(p)
        if stat.S_ISREG(st.st_mode):
            kind, size, content = "f", str(st.st_size), filesha(p)
        elif stat.S_ISDIR(st.st_mode):
            kind, size, content = "d", "-", "-"
        elif stat.S_ISLNK(st.st_mode):
            kind, size, content = "l", "-", os.readlink(p)
        else:
            kind, size, content = "o", "-", "%x" % st.st_rdev
        print("\t".join([rel or ".", kind, "%04o" % stat.S_IMODE(st.st_mode),
                         str(st.st_uid), str(st.st_gid), size, content, xattrs(p)]))
        if kind == "d":
            for n in sorted(os.listdir(p), reverse=True):
                stack.append(os.path.join(rel, n) if rel else n)


def load(path):
    d = {}
    with open(path, encoding="utf-8", errors="surrogateescape") as f:
        for line in f:
            a = line.rstrip("\n").split("\t")
            d[a[0]] = a[1:]
    return d


def label(xa):
    for part in xa.split(";"):
        if part.startswith("security.selinux="):
            return bytes.fromhex(part.split("=", 1)[1]).rstrip(b"\0").decode()
    return "-"


def state(p, a, b):
    return "added" if p not in a else "removed" if p not in b else "changed"


def compare(pa, pb, pinv=None):
    a, b = load(pa), load(pb)
    changed = [p for p in sorted(set(a) | set(b)) if a.get(p) != b.get(p)]
    if pinv is None:
        for p in changed:
            print("DIFF", state(p, a, b), p)
            print("   A", a.get(p))
            print("   B", b.get(p))
        if changed:
            print("DIFFERENT: %d of %d entries" % (len(changed), len(b)))
            return 1
        print("IDENTICAL: %d entries (files, dirs, links: content, mode, owner, xattrs)" % len(b))
        return 0
    inv = {}
    with open(pinv) as f:
        for line in f:
            if line.strip() and not line.startswith("#"):
                p, size, sha, mode, ug, lbl = line.split()
                inv[p] = (size, sha, mode, ug, lbl)
    bad = 0
    for p, (size, sha, mode, ug, lbl) in sorted(inv.items()):
        e = b.get(p)
        got = None if e is None else (e[4], e[5], e[1], "%s:%s" % (e[2], e[3]), label(e[6]))
        if e is None or e[0] != "f" or got != (size, sha, mode, ug, lbl):
            print("MISMATCH", p)
            print("   want", (size, sha, mode, ug, lbl))
            print("   got ", got)
            bad += 1
    dirs = 0
    for p in changed:
        if p in inv:
            continue
        kind = (b.get(p) or a.get(p))[0]
        if kind == "d":
            print("DIR", state(p, a, b), p)
            dirs += 1
        else:
            print("UNEXPECTED", state(p, a, b), p)
            bad += 1
    print("%s: %d inventory files checked, %d directories differ, %d problems"
          % ("FAIL" if bad else "OK", len(inv), dirs, bad))
    return 1 if bad else 0


if len(sys.argv) == 3 and sys.argv[1] == "scan":
    scan(sys.argv[2])
elif len(sys.argv) in (4, 5) and sys.argv[1] == "compare":
    sys.exit(compare(*sys.argv[2:]))
else:
    sys.exit(__doc__)
