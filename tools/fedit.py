#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 RayShocker
"""fedit.py FILE SHA256_BEFORE SHA256_AFTER OP [OP ...]
  rep OLD NEW        replace OLD (must occur once) with NEW
  after PREFIX LINE  insert LINE after the one line that starts with PREFIX
  append TEXT        append TEXT
Backslash escapes (\\n, \\t) are decoded. The file is rewritten in place
(same inode, mode, owner and xattrs) only if the result has SHA256_AFTER."""
import hashlib
import sys


def sha(b):
    return hashlib.sha256(b).hexdigest()


def dec(s):
    return s.encode().decode("unicode_escape").encode("latin-1")


if len(sys.argv) < 5:
    sys.exit(__doc__)
path, before, after, ops = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4:]
data = open(path, "rb").read()
if sha(data) == after:
    print("already done", path)
    sys.exit(0)
if sha(data) != before:
    sys.exit("STOP: %s has sha256 %s, expected %s" % (path, sha(data), before))
i = 0
while i < len(ops):
    op = ops[i]
    if op == "rep" and i + 2 < len(ops):
        old, new = dec(ops[i + 1]), dec(ops[i + 2])
        i += 3
        if data.count(old) != 1:
            sys.exit("STOP: %r occurs %d times in %s" % (old, data.count(old), path))
        data = data.replace(old, new)
    elif op == "after" and i + 2 < len(ops):
        prefix, line = dec(ops[i + 1]), dec(ops[i + 2])
        i += 3
        lines = data.splitlines(keepends=True)
        hits = [n for n, x in enumerate(lines) if x.startswith(prefix)]
        if len(hits) != 1:
            sys.exit("STOP: %d lines start with %r in %s" % (len(hits), prefix, path))
        lines.insert(hits[0] + 1, line)
        data = b"".join(lines)
    elif op == "append" and i + 1 < len(ops):
        data += dec(ops[i + 1])
        i += 2
    else:
        sys.exit(__doc__)
if sha(data) != after:
    sys.exit("STOP: result sha256 %s, expected %s; %s not written" % (sha(data), after, path))
with open(path, "r+b") as f:
    f.seek(0)
    f.write(data)
    f.truncate()
print("OK", path)
