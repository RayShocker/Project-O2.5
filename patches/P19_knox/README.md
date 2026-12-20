# P19: Knox (test 2026-12-20)

Inspired by [KnoxPatch](https://github.com/salvogiangri/KnoxPatch).

## `/system/framework/knoxsdk.jar`

[P19_knoxsdk.patch](P19_knoxsdk.patch)

```
sha256 before  b829ceccb7af0eb0535f3a486cbd1dddb948851357b7f18a7859ff5bb3b57e74
sha256 after   eb6f0cdc906877c2c1948814bcc49ea4645f8468cccb578c2784bb5ac31d0c54
```

## `/system/framework/samsungkeystoreutils.jar`

[P19_samsungkeystoreutils.patch](P19_samsungkeystoreutils.patch)

```
sha256 before  7a0d971c9adf91ba90665cd557bd0ec1dc4b481f081989d39dbb5c37bf97bee0
sha256 after   1dcacaafd028719a7c0982da13ecea622d0aa77832e3ca401f73fd501eaf4c52
```

## `/system/framework/services.jar`

[P19_services.patch](P19_services.patch)

```
sha256 before  dfcc164aae68767650307696d20430b756147d9d01aaef741ac47d3d7a3b9d2e
sha256 after   ae2d808460cdd130c747695ca8815d520ff3f6ee64dacc34c4a221e775953e2b
```

## `/system/build.prop`

```
sha256 before  58036ac92de0fdb7b0c7d5415383ff938dead15cffe566f84b21691a4315a304
sha256 after   fc8b0019382fd40d96702acc1f583f268d387b8c8b5fcbf006f073128518eb35
```

```diff
+wlan.wfd.hdcp=disable
```

## files emptied

```
system/lib/libhal.wsm.samsung.so    114464 -> 0  0644 0:0 u:object_r:system_lib_file:s0
system/lib64/libhal.wsm.samsung.so  149864 -> 0  0644 0:0 u:object_r:system_lib_file:s0
```

## files removed

```
system/framework/oat/arm/samsungkeystoreutils.odex
system/framework/oat/arm/samsungkeystoreutils.vdex
system/framework/oat/arm64/samsungkeystoreutils.odex
system/framework/oat/arm64/samsungkeystoreutils.vdex
```
