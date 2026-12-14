# P13: init (test 2026-12-14)

## P13: `/system/etc/init/teegris_v3.rc`

```diff
--- a/system/etc/init/teegris_v3.rc
+++ b/system/etc/init/teegris_v3.rc
@@ -5,11 +5,11 @@
     mkdir /dev/socket/iwt/ca 0770 system system
     start tz_service
     start tz_msg_recv
-#   wait_for_prop vendor.tzdaemon Ready
+    wait_for_prop vendor.tzdaemon Ready
     setprop vendor.TEEGRIS.loaded true
     write /proc/iccc_ready 1
     start tzts_service
-#   wait_for_prop vendor.tzts_daemon Ready
+    wait_for_prop vendor.tzts_daemon Ready
 
 on post-fs-data
 # TEEGRIS service
```

## P13: `/vendor/etc/init/teegris_v3.rc`

```diff
--- a/vendor/etc/init/teegris_v3.rc
+++ b/vendor/etc/init/teegris_v3.rc
@@ -5,11 +5,11 @@
     mkdir /dev/socket/iwt/ca 0770 system system
     start tz_service
     start tz_msg_recv
-#   wait_for_prop vendor.tzdaemon Ready
+    wait_for_prop vendor.tzdaemon Ready
     setprop vendor.TEEGRIS.loaded true
     write /proc/iccc_ready 1
     start tzts_service
-#   wait_for_prop vendor.tzts_daemon Ready
+    wait_for_prop vendor.tzts_daemon Ready
 
 on post-fs-data
 # TEEGRIS service
```
