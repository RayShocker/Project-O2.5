# P02, P03, P05, P06: init and properties (test 2026-12-13)

## P02: `/system/etc/prop.default`

```diff
--- a/system/etc/prop.default
+++ b/system/etc/prop.default
@@ -7,7 +7,7 @@
 ro.oem_unlock_supported=1
 ro.secure=1
 security.perf_harden=1
-ro.adb.secure=1
+ro.adb.secure=0
 ro.allow.mock.location=0
 ro.factory_mode=0
 ro.vendor.mg_factory_mode=0
@@ -48,5 +48,6 @@
 ro.setupwizard.mode=OPTIONAL
 ro.opa.eligible_device=true
 ro.com.google.gmsversion=10_202005
-persist.sys.usb.config=none
+persist.sys.usb.config=adb
+
 
```

## P03: `/system/etc/init/teegris_v3.rc`

```diff
--- a/system/etc/init/teegris_v3.rc
+++ b/system/etc/init/teegris_v3.rc
@@ -5,11 +5,11 @@
     mkdir /dev/socket/iwt/ca 0770 system system
     start tz_service
     start tz_msg_recv
-    wait_for_prop vendor.tzdaemon Ready
+#   wait_for_prop vendor.tzdaemon Ready
     setprop vendor.TEEGRIS.loaded true
     write /proc/iccc_ready 1
     start tzts_service
-    wait_for_prop vendor.tzts_daemon Ready
+#   wait_for_prop vendor.tzts_daemon Ready
 
 on post-fs-data
 # TEEGRIS service
```

## P03: `/vendor/etc/init/teegris_v3.rc`

```diff
--- a/vendor/etc/init/teegris_v3.rc
+++ b/vendor/etc/init/teegris_v3.rc
@@ -5,11 +5,11 @@
     mkdir /dev/socket/iwt/ca 0770 system system
     start tz_service
     start tz_msg_recv
-    wait_for_prop vendor.tzdaemon Ready
+#   wait_for_prop vendor.tzdaemon Ready
     setprop vendor.TEEGRIS.loaded true
     write /proc/iccc_ready 1
     start tzts_service
-    wait_for_prop vendor.tzts_daemon Ready
+#   wait_for_prop vendor.tzts_daemon Ready
 
 on post-fs-data
 # TEEGRIS service
```

## P05: `/vendor/ueventd.rc`

```diff
--- a/vendor/ueventd.rc
+++ b/vendor/ueventd.rc
@@ -239,6 +239,7 @@
 # TEEGRIS
 /dev/tzdev              0666   system     system
 /dev/tziwsock           0666   system     system
+/dev/tziwshmem          0660   system     system
 /dev/ionfd2phys         0660   system     system
 /dev/tuihw              0660   system     system
 /dev/tzirs              0660   system     system
```

## P06: `/vendor/default.prop`

```diff
--- a/vendor/default.prop
+++ b/vendor/default.prop
@@ -6,7 +6,8 @@
 ro.surface_flinger.has_wide_color_display=true
 ro.surface_flinger.has_HDR_display=true
 ro.surface_flinger.use_color_management=true
-persist.sys.usb.config=mtp,conn_gadget
+persist.sys.usb.config=mtp,adb
+#fallbk
 ro.zygote=zygote64_32
 ro.logd.size.stats=64K
 log.tag.stats_log=I
```
