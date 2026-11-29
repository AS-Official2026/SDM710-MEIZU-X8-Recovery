# run 46212627282 — 2026-11-29T01:54:00Z

## resources
4
               total        used        free      shared  buff/cache   available
Mem:              15           0           4           0          10          14
Swap:             15           0          15
Filesystem      Size  Used Avail Use% Mounted on
/dev/root       146G   84G   63G  58% /

## build.log last 60 lines
```
[ 78% 190/241] compile out/soong/.bootstrap/soong-rust/test/android/soong/rust.a
[ 79% 191/241] compile out/soong/.bootstrap/soong-rust/test/test.a
[ 79% 192/241] test android/soong/filesystem
[ 80% 193/241] link out/soong/.bootstrap/soong-rust/test/test
[ 80% 194/241] compile out/soong/.bootstrap/soong-rust/pkg/android/soong/rust.a
[ 80% 195/241] compile out/soong/.bootstrap/soong-sh/test/android/soong/sh.a
[ 81% 196/241] compile out/soong/.bootstrap/soong-sh/test/test.a
[ 81% 197/241] link out/soong/.bootstrap/soong-sh/test/test
[ 82% 198/241] test android/soong/sh
[ 82% 199/241] compile out/soong/.bootstrap/soong-sh/pkg/android/soong/sh.a
[ 82% 200/241] compile out/soong/.bootstrap/soong-apex/test/android/soong/apex.a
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
[ 91% 221/241] compile out/soong/.bootstrap/soong-sdk/test/android/soong/sdk.a
[ 92% 222/241] compile out/soong/.bootstrap/soong-sdk/test/test.a
[ 92% 223/241] test android/soong/bp2build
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
[ 97% 236/241] test android/soong/aidl
[ 98% 237/241] link out/soong/.bootstrap/soong_build/obj/a.out
[ 98% 238/241] cp out/soong/.bootstrap/bin/soong_build
[ 99% 239/241] out/soong/.bootstrap/bin/soong_build out/soong/build.ninja
FAILED: out/soong/build.ninja
cd "$(dirname "out/soong/.bootstrap/bin/soong_build")" && BUILDER="$PWD/$(basename "out/soong/.bootstrap/bin/soong_build")" && cd / && env -i "$BUILDER"     --top "$TOP"     --out "out/soong"     -n "out"     -d "out/soong/build.ninja.d"     -t -l out/.module_paths/Android.bp.list -globFile out/soong/.bootstrap/build-globs.ninja -o out/soong/build.ninja --available_env out/soong/soong.environment.available --used_env out/soong/soong.environment.used Android.bp
error: external/grpc-grpc-java/netty/shaded/Android.bp:31:1: "grpc-java-netty-shaded" depends on undefined module "grpc-netty-shaded-1.16.1-jar"
error: external/grpc-grpc-java/context/Android.bp:26:1: "grpc-java-context" depends on undefined module "error_prone_annotations"
error: external/grpc-grpc-java/context/Android.bp:26:1: "grpc-java-context" depends on undefined module "guava"
error: external/grpc-grpc-java/context/Android.bp:26:1: "grpc-java-context" depends on undefined module "jsr305"
[ 99% 240/241] test android/soong/apex
[100% 241/241] test android/soong/sdk
ninja: build stopped: subcommand failed.
01:54:00 soong bootstrap failed with: exit status 1
```

## error lines (first 60)
```
966:FAILED: out/soong/build.ninja
968:error: external/grpc-grpc-java/netty/shaded/Android.bp:31:1: "grpc-java-netty-shaded" depends on undefined module "grpc-netty-shaded-1.16.1-jar"
970:error: external/grpc-grpc-java/context/Android.bp:26:1: "grpc-java-context" depends on undefined module "guava"
971:error: external/grpc-grpc-java/context/Android.bp:26:1: "grpc-java-context" depends on undefined module "jsr305"
974:ninja: build stopped: subcommand failed.
975:01:54:00 soong bootstrap failed with: exit status 1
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
[ 91% 221/241] compile out/soong/.bootstrap/soong-sdk/test/android/soong/sdk.a
[ 92% 222/241] compile out/soong/.bootstrap/soong-sdk/test/test.a
[ 92% 223/241] test android/soong/bp2build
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
[ 97% 236/241] test android/soong/aidl
[ 98% 237/241] link out/soong/.bootstrap/soong_build/obj/a.out
[ 98% 238/241] cp out/soong/.bootstrap/bin/soong_build
[ 99% 239/241] out/soong/.bootstrap/bin/soong_build out/soong/build.ninja
FAILED: out/soong/build.ninja
cd "$(dirname "out/soong/.bootstrap/bin/soong_build")" && BUILDER="$PWD/$(basename "out/soong/.bootstrap/bin/soong_build")" && cd / && env -i "$BUILDER"     --top "$TOP"     --out "out/soong"     -n "out"     -d "out/soong/build.ninja.d"     -t -l out/.module_paths/Android.bp.list -globFile out/soong/.bootstrap/build-globs.ninja -o out/soong/build.ninja --available_env out/soong/soong.environment.available --used_env out/soong/soong.environment.used Android.bp
error: external/grpc-grpc-java/netty/shaded/Android.bp:31:1: "grpc-java-netty-shaded" depends on undefined module "grpc-netty-shaded-1.16.1-jar"
error: external/grpc-grpc-java/context/Android.bp:26:1: "grpc-java-context" depends on undefined module "error_prone_annotations"
error: external/grpc-grpc-java/context/Android.bp:26:1: "grpc-java-context" depends on undefined module "guava"
error: external/grpc-grpc-java/context/Android.bp:26:1: "grpc-java-context" depends on undefined module "jsr305"
[ 99% 240/241] test android/soong/apex
[100% 241/241] test android/soong/sdk
ninja: build stopped: subcommand failed.
01:54:00 soong bootstrap failed with: exit status 1
```

## artifact dir
```
total 16
drwxr-xr-x 2 runner runner 4096 Nov 29 01:54 .
drwxr-xr-x 8 runner runner 4096 Nov 29 01:51 ..
-rw-r--r-- 1 runner runner   25 Nov 29 01:54 BUILD-FAILED.txt
-rw-r--r-- 1 runner runner   62 Nov 29 01:51 sync.log
```
