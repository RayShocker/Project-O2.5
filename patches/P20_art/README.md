# P20: ART boot image (test 2026-12-20)

## jars

```
/apex/com.android.runtime/javalib/core-oj.jar
/apex/com.android.runtime/javalib/core-libart.jar
/apex/com.android.runtime/javalib/okhttp.jar
/apex/com.android.runtime/javalib/bouncycastle.jar
/apex/com.android.runtime/javalib/apache-xml.jar
/system/framework/framework.jar
/system/framework/ext.jar
/system/framework/telephony-common.jar
/system/framework/voip-common.jar
/system/framework/ims-common.jar
/system/framework/knoxsdk.jar
/system/framework/knoxanalyticssdk.jar
/system/framework/smartbondingservice.jar
/system/framework/securetimersdk.jar
/system/framework/fipstimakeystore.jar
/system/framework/timakeystore.jar
/system/framework/sec_sdp_sdk.jar
/system/framework/sec_sdp_hidden_sdk.jar
/system/framework/drutils.jar
/system/framework/android.test.base.jar
/system/framework/ucmopensslenginehelper.jar
/system/framework/esecomm.jar
```

## boot image profile

```
profman --dump-classes-and-methods --profile-file=/system/etc/boot-image.prof (--apk=JAR --dex-location=JAR)... > boot-image.txt
profman --create-profile-from=boot-image.txt (--apk=JAR --dex-location=JAR)... --reference-profile-file=boot.prof
```

## compile (arm64, arm)

```
dex2oat --runtime-arg -Xms64m --runtime-arg -Xmx64m --compiler-filter=speed-profile --profile-file=boot.prof --dirty-image-objects=/system/etc/dirty-image-objects (--dex-file=JAR --dex-location=JAR)... --oat-file=ISA/boot.oat --oat-location=/system/framework/ISA/boot.oat --image=ISA/boot.art --base=0x70000000 --instruction-set=ISA --instruction-set-variant=cortex-a53 --instruction-set-features=default --no-inline-from=core-oj.jar
```

## files

[`inventory/system_p19_p20.txt`](../../inventory/system_p19_p20.txt)
