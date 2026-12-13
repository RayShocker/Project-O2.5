# P02, P05, P06: init and properties (test 2026-12-14)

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
