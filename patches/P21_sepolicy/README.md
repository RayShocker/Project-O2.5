# P21: vendor, SELinux policy (test 2026-12-20)

## `/vendor/etc/selinux/vendor_sepolicy.cil`

```
sha256 before  88029fbc98b65d8f41e7e020cda1caacc45ddfa5b05c6180102bf9e685a80496
sha256 after   192d251b847777700c805dfd5a3552b8d3f6ca8860d77ef5838b3ec58315d993
```

```diff
+
+(fsuse xattr ecryptfs (u object_r labeledfs ((s0) (s0))))
```

## `/vendor/etc/selinux/precompiled_sepolicy`

```
sha256 before  39ed8de955bd025e0c230a9d4f785c74281d7ce4cfb41e4d95545fab2914dbc2
0xabaf4        12 -> 13
0xabb29        insert 0800000065637279707466730100000001000000f9000000010000000100000040000000000000000000000001000000
sha256 after   654459df7cdce19f202fb04260056975e676e18ea63cee3c5dc752d8472c0b6a
```
