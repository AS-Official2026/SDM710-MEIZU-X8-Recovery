# run 46207021485 — 2026-11-29T00:41:26Z

## resources
4
               total        used        free      shared  buff/cache   available
Mem:              15           0           2           0          12          14
Swap:             15           0          15
Filesystem      Size  Used Avail Use% Mounted on
/dev/root       146G   80G   66G  55% /

## build.log last 60 lines
```
[ 83% 201/241] compile out/soong/.bootstrap/soong-apex/test/test.a
[ 83% 202/241] link out/soong/.bootstrap/soong-apex/test/test
[ 84% 203/241] test android/soong/rust
[ 84% 204/241] compile out/soong/.bootstrap/soong-apex/pkg/android/soong/apex.a
[ 85% 205/241] compile out/soong/.bootstrap/aidl-soong-rules/test/android/soong/aidl.a
[ 85% 206/241] compile out/soong/.bootstrap/aidl-soong-rules/test/test.a
[ 85% 207/241] link out/soong/.bootstrap/aidl-soong-rules/test/test
[ 86% 208/241] test android/soong/java
[ 86% 209/241] compile out/soong/.bootstrap/aidl-soong-rules/pkg/android/soong/aidl.a
[ 87% 210/241] compile out/soong/.bootstrap/gki-soong-rules/test/android/soong/gki.a
[ 87% 211/241] compile out/soong/.bootstrap/gki-soong-rules/test/test.a
[ 87% 212/241] link out/soong/.bootstrap/gki-soong-rules/test/test
[ 88% 213/241] test android/soong/gki
[ 88% 214/241] compile out/soong/.bootstrap/gki-soong-rules/pkg/android/soong/gki.a
[ 89% 215/241] compile out/soong/.bootstrap/soong-art/pkg/android/soong/art.a
[ 89% 216/241] compile out/soong/.bootstrap/soong-bp2build/test/android/soong/bp2build.a
[ 90% 217/241] compile out/soong/.bootstrap/soong-bp2build/test/test.a
[ 90% 218/241] test android/soong/cc
[ 90% 219/241] compile out/soong/.bootstrap/soong-bp2build/pkg/android/soong/bp2build.a
[ 91% 220/241] link out/soong/.bootstrap/soong-bp2build/test/test
[ 91% 221/241] test android/soong/bp2build
[ 92% 222/241] compile out/soong/.bootstrap/soong-sdk/test/android/soong/sdk.a
[ 92% 223/241] compile out/soong/.bootstrap/soong-sdk/test/test.a
[ 92% 224/241] compile out/soong/.bootstrap/soong-sdk/pkg/android/soong/sdk.a
[ 93% 225/241] compile out/soong/.bootstrap/soong-suite-harness/pkg/android/soong/tradefed/suite_harness.a
[ 93% 226/241] compile out/soong/.bootstrap/soong-sysprop/test/android/soong/sysprop.a
[ 94% 227/241] compile out/soong/.bootstrap/soong-sysprop/test/test.a
[ 94% 228/241] link out/soong/.bootstrap/soong-sdk/test/test
[ 95% 229/241] link out/soong/.bootstrap/soong-sysprop/test/test
[ 95% 230/241] test android/soong/sysprop
[ 95% 231/241] compile out/soong/.bootstrap/soong-sysprop/pkg/android/soong/sysprop.a
[ 96% 232/241] compile out/soong/.bootstrap/soong-selinux/pkg/android/soong/selinux.a
[ 96% 233/241] compile out/soong/.bootstrap/soong-vold_defaults/pkg/system/vold.a
[ 97% 234/241] compile out/soong/.bootstrap/xsdc-soong-rules/pkg/android/soong/xsdc.a
[ 97% 235/241] compile out/soong/.bootstrap/soong_build/obj/soong_build.a
[ 97% 236/241] link out/soong/.bootstrap/soong_build/obj/a.out
[ 98% 237/241] cp out/soong/.bootstrap/bin/soong_build
[ 98% 238/241] test android/soong/aidl
[ 99% 239/241] out/soong/.bootstrap/bin/soong_build out/soong/build.ninja
FAILED: out/soong/build.ninja
cd "$(dirname "out/soong/.bootstrap/bin/soong_build")" && BUILDER="$PWD/$(basename "out/soong/.bootstrap/bin/soong_build")" && cd / && env -i "$BUILDER"     --top "$TOP"     --out "out/soong"     -n "out"     -d "out/soong/build.ninja.d"     -t -l out/.module_paths/Android.bp.list -globFile out/soong/.bootstrap/build-globs.ninja -o out/soong/build.ninja --available_env out/soong/soong.environment.available --used_env out/soong/soong.environment.used Android.bp
error: hardware/interfaces/tests/bar/1.0/Android.bp:12:1: "android.hardware.tests.bar@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/broadcastradio/2.0/Android.bp:12:1: "android.hardware.broadcastradio@2.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/wifi/supplicant/1.1/Android.bp:12:1: "android.hardware.wifi.supplicant@1.1-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: system/tools/hidl/test/vendor/1.1/Android.bp:12:1: "hidl.tests.vendor@1.1-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/weaver/1.0/Android.bp:12:1: "android.hardware.weaver@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/drm/1.2/Android.bp:12:1: "android.hardware.drm@1.2-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/input/common/1.0/Android.bp:12:1: "android.hardware.input.common@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/gnss/2.1/Android.bp:12:1: "android.hardware.gnss@2.1-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/wifi/supplicant/1.0/Android.bp:12:1: "android.hardware.wifi.supplicant@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: system/libhidl/transport/safe_union/1.0/Android.bp:12:1: "android.hidl.safe_union@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/nfc/1.2/Android.bp:12:1: "android.hardware.nfc@1.2-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/biometrics/fingerprint/2.1/Android.bp:12:1: "android.hardware.biometrics.fingerprint@2.1-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/vibrator/1.3/Android.bp:12:1: "android.hardware.vibrator@1.3-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: vendor/qcom/opensource/interfaces/wifi/hostapd/1.0/Android.bp:3:1: "vendor.qti.hardware.wifi.hostapd@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/bluetooth/a2dp/1.0/Android.bp:12:1: "android.hardware.bluetooth.a2dp@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
[ 99% 240/241] test android/soong/apex
[100% 241/241] test android/soong/sdk
ninja: build stopped: subcommand failed.
00:41:26 soong bootstrap failed with: exit status 1
```

## error lines (first 60)
```
966:FAILED: out/soong/build.ninja
968:error: hardware/interfaces/tests/bar/1.0/Android.bp:12:1: "android.hardware.tests.bar@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
969:error: hardware/interfaces/broadcastradio/2.0/Android.bp:12:1: "android.hardware.broadcastradio@2.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
970:error: hardware/interfaces/wifi/supplicant/1.1/Android.bp:12:1: "android.hardware.wifi.supplicant@1.1-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
971:error: system/tools/hidl/test/vendor/1.1/Android.bp:12:1: "hidl.tests.vendor@1.1-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
972:error: hardware/interfaces/weaver/1.0/Android.bp:12:1: "android.hardware.weaver@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
973:error: hardware/interfaces/drm/1.2/Android.bp:12:1: "android.hardware.drm@1.2-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
974:error: hardware/interfaces/input/common/1.0/Android.bp:12:1: "android.hardware.input.common@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
975:error: hardware/interfaces/gnss/2.1/Android.bp:12:1: "android.hardware.gnss@2.1-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
976:error: hardware/interfaces/wifi/supplicant/1.0/Android.bp:12:1: "android.hardware.wifi.supplicant@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
977:error: system/libhidl/transport/safe_union/1.0/Android.bp:12:1: "android.hidl.safe_union@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
978:error: hardware/interfaces/nfc/1.2/Android.bp:12:1: "android.hardware.nfc@1.2-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
979:error: hardware/interfaces/biometrics/fingerprint/2.1/Android.bp:12:1: "android.hardware.biometrics.fingerprint@2.1-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
980:error: hardware/interfaces/vibrator/1.3/Android.bp:12:1: "android.hardware.vibrator@1.3-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
981:error: vendor/qcom/opensource/interfaces/wifi/hostapd/1.0/Android.bp:3:1: "vendor.qti.hardware.wifi.hostapd@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
982:error: hardware/interfaces/bluetooth/a2dp/1.0/Android.bp:12:1: "android.hardware.bluetooth.a2dp@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
985:ninja: build stopped: subcommand failed.
986:00:41:26 soong bootstrap failed with: exit status 1
```

## context around first error
```
[ 87% 210/241] compile out/soong/.bootstrap/gki-soong-rules/test/android/soong/gki.a
[ 87% 211/241] compile out/soong/.bootstrap/gki-soong-rules/test/test.a
[ 87% 212/241] link out/soong/.bootstrap/gki-soong-rules/test/test
[ 88% 213/241] test android/soong/gki
[ 88% 214/241] compile out/soong/.bootstrap/gki-soong-rules/pkg/android/soong/gki.a
[ 89% 215/241] compile out/soong/.bootstrap/soong-art/pkg/android/soong/art.a
[ 89% 216/241] compile out/soong/.bootstrap/soong-bp2build/test/android/soong/bp2build.a
[ 90% 217/241] compile out/soong/.bootstrap/soong-bp2build/test/test.a
[ 90% 218/241] test android/soong/cc
[ 90% 219/241] compile out/soong/.bootstrap/soong-bp2build/pkg/android/soong/bp2build.a
[ 91% 220/241] link out/soong/.bootstrap/soong-bp2build/test/test
[ 91% 221/241] test android/soong/bp2build
[ 92% 222/241] compile out/soong/.bootstrap/soong-sdk/test/android/soong/sdk.a
[ 92% 223/241] compile out/soong/.bootstrap/soong-sdk/test/test.a
[ 92% 224/241] compile out/soong/.bootstrap/soong-sdk/pkg/android/soong/sdk.a
[ 93% 225/241] compile out/soong/.bootstrap/soong-suite-harness/pkg/android/soong/tradefed/suite_harness.a
[ 93% 226/241] compile out/soong/.bootstrap/soong-sysprop/test/android/soong/sysprop.a
[ 94% 227/241] compile out/soong/.bootstrap/soong-sysprop/test/test.a
[ 94% 228/241] link out/soong/.bootstrap/soong-sdk/test/test
[ 95% 229/241] link out/soong/.bootstrap/soong-sysprop/test/test
[ 95% 230/241] test android/soong/sysprop
[ 95% 231/241] compile out/soong/.bootstrap/soong-sysprop/pkg/android/soong/sysprop.a
[ 96% 232/241] compile out/soong/.bootstrap/soong-selinux/pkg/android/soong/selinux.a
[ 96% 233/241] compile out/soong/.bootstrap/soong-vold_defaults/pkg/system/vold.a
[ 97% 234/241] compile out/soong/.bootstrap/xsdc-soong-rules/pkg/android/soong/xsdc.a
[ 97% 235/241] compile out/soong/.bootstrap/soong_build/obj/soong_build.a
[ 97% 236/241] link out/soong/.bootstrap/soong_build/obj/a.out
[ 98% 237/241] cp out/soong/.bootstrap/bin/soong_build
[ 98% 238/241] test android/soong/aidl
[ 99% 239/241] out/soong/.bootstrap/bin/soong_build out/soong/build.ninja
FAILED: out/soong/build.ninja
cd "$(dirname "out/soong/.bootstrap/bin/soong_build")" && BUILDER="$PWD/$(basename "out/soong/.bootstrap/bin/soong_build")" && cd / && env -i "$BUILDER"     --top "$TOP"     --out "out/soong"     -n "out"     -d "out/soong/build.ninja.d"     -t -l out/.module_paths/Android.bp.list -globFile out/soong/.bootstrap/build-globs.ninja -o out/soong/build.ninja --available_env out/soong/soong.environment.available --used_env out/soong/soong.environment.used Android.bp
error: hardware/interfaces/tests/bar/1.0/Android.bp:12:1: "android.hardware.tests.bar@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/broadcastradio/2.0/Android.bp:12:1: "android.hardware.broadcastradio@2.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/wifi/supplicant/1.1/Android.bp:12:1: "android.hardware.wifi.supplicant@1.1-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: system/tools/hidl/test/vendor/1.1/Android.bp:12:1: "hidl.tests.vendor@1.1-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/weaver/1.0/Android.bp:12:1: "android.hardware.weaver@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/drm/1.2/Android.bp:12:1: "android.hardware.drm@1.2-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/input/common/1.0/Android.bp:12:1: "android.hardware.input.common@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/gnss/2.1/Android.bp:12:1: "android.hardware.gnss@2.1-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/wifi/supplicant/1.0/Android.bp:12:1: "android.hardware.wifi.supplicant@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: system/libhidl/transport/safe_union/1.0/Android.bp:12:1: "android.hidl.safe_union@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/nfc/1.2/Android.bp:12:1: "android.hardware.nfc@1.2-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/biometrics/fingerprint/2.1/Android.bp:12:1: "android.hardware.biometrics.fingerprint@2.1-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/vibrator/1.3/Android.bp:12:1: "android.hardware.vibrator@1.3-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: vendor/qcom/opensource/interfaces/wifi/hostapd/1.0/Android.bp:3:1: "vendor.qti.hardware.wifi.hostapd@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
error: hardware/interfaces/bluetooth/a2dp/1.0/Android.bp:12:1: "android.hardware.bluetooth.a2dp@1.0-vts.fuzzer" depends on undefined module "vts_proto_fuzzer_default"
[ 99% 240/241] test android/soong/apex
[100% 241/241] test android/soong/sdk
ninja: build stopped: subcommand failed.
00:41:26 soong bootstrap failed with: exit status 1
```

## artifact dir
```
total 16
drwxr-xr-x 2 runner runner 4096 Nov 29 00:41 .
drwxr-xr-x 8 runner runner 4096 Nov 29 00:39 ..
-rw-r--r-- 1 runner runner   25 Nov 29 00:41 BUILD-FAILED.txt
-rw-r--r-- 1 runner runner   62 Nov 29 00:39 sync.log
```
