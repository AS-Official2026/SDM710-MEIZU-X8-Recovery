# TWRP / Skyward-style Recovery for Meizu X8 (M1852)

给魅族 X8（`m1852`，sdm710，A-only，无 super，recovery 分区 64MB）用的 recovery 构建仓库。
设备树来自 `E:\M1852Q IOS\_research\x_MZrec\recovery_device_meizu_m1852-fox_12.1`
（OrangeFox 12.1 / MoKee 2020-2022，与本机 ROM 的 `boot.img` 内核 SHA256 完全一致）。

## 为什么不直接编 Skyward

Skyward（[kirklin/skyward](https://github.com/kirklin/skyward)）是 Rust 从零写的 recovery，
**不是 TWRP 分支**，它的运行期硬依赖与 X8 冲突：

| Skyward 依赖 | 源码证据 | X8 现实 |
|---|---|---|
| `super` 动态分区 | `crates/skyward/src/main.rs:91` `default_value = "/dev/block/by-name/super"`，全仓 520 处 | 无 super，物理 system(3G)/vendor(1G) |
| A/B slot | `crates/skyward/src/backup.rs:368` `context("not an A/B phone")` | A-only，无 slot |
| VAB snapshot | `crates/skyward/src/backup.rs:360` `snapshot_state()` | 无 virtual A/B |
| Keymint AIDL | 全仓 58 处 | keymaster 3.0 + FDE（8.1 底包） |

它的设备适配是 `devices/<codename>.toml` + 在**原厂 recovery 镜像**上叠二进制，
现有 22 个配置全部是 2025+ 的小米（Android 16/17）。给 X8 做支持等于补一套 legacy
存储/解密后端，属于源码级开发，不是“编一下/移一下”。

所以本仓库走 TWRP 12.1 路线（Skyward 是 TWRP-12.1 系同代基线，这套 `TW_*` 参数通用）。

## 仓库结构

```
.
├─ device/meizu/m1852/          # 设备树（内核/DTB/fstab/twrp.flags/FBE 解密库）
│  ├─ AndroidProducts.mk        # 提供 skyward_m1852-eng 与 twrp_m1852-eng 两个 lunch
│  ├─ skyward_m1852.mk          # 产品定义（vendor/skyward 缺失时自动回退 vendor/twrp）
│  ├─ twrp_m1852.mk
│  ├─ BoardConfig.mk            # 4.9 内核 / 64MB recovery / portrait_hdpi / Y_OFFSET 51
│  ├─ recovery.fstab            # system_root / vendor / data(fileencryption=ice) / misc
│  ├─ prebuilt/Image.gz-dtb     # 12.38MB，取自当前 ROM boot.img
│  ├─ prebuilt/dtbo.img
│  └─ recovery/root/...         # init.recovery.qcom.rc、twrp.flags、keymaster4、vendor 库
├─ build.sh                     # 本地 Linux：repo init/sync → 注入设备树 → mka recoveryimage
└─ .github/workflows/           # 云端编译（本机不用装 Linux）
```

## 本地编译

```bash
sudo apt install -y git rsync repo build-essential zip unzip curl python3
./build.sh
# 产物：out/recovery-m1852-<时间戳>.img（通常 30–50MB，塞得进 64MB 分区）
```

`github.com` 直连不通时用镜像：

```bash
MIRROR=https://ghfast.top/https://github.com/ ./build.sh
```

只想要纯 TWRP 产品名（不用 skyward 的）：

```bash
LUNCH_TARGET=twrp_m1852-eng ./build.sh
```

资源要求：**≥16G 内存、≥150G 空闲盘**（源码 ~40G，out ~30G）。2 核 / 3.7G 的虚拟机跑不动。

## 云端编译（无需 Linux）

1. 把这个目录推到一个 GitHub 仓库；
2. Actions → **Build TWRP recovery for Meizu X8 (m1852)** → Run workflow；
   默认参数已是 `platform_manifest_twrp_aosp` / `twrp-12.1` / `skyward_m1852-eng`，直接跑；
3. 跑完在 artifact 里下 `recovery-m1852.img`（带 sha256）。

## 刷入

```bash
fastboot flash recovery recovery-m1852-*.img
fastboot reboot recovery        # 或关机后 音量上 + 电源
```

- recovery 分区 **64MB**，镜像 30–50MB；
- 底包 `vbmeta` 的 flags=3（verity + hashtree 全关），不需要再签 AVB；
- 进 recovery 后 `/data` 打不开属于 FBE key 问题（本树已开 `TW_FSCRYPT_VERSION=1` +
  `BOARD_USES_QCOM_FBE_DECRYPTION`），先 `Format Data`（GSI 流程本来也要清）。

## 已知注意事项

1. `skyward_m1852.mk` 里 `SKYWARD_COMMON_MK := vendor/skyward/config/common.mk`
   —— 若你的 manifest 用的是别的路径，改这一行；两条都不存在时 build 会报错提示。
2. `twrp.dependencies` 指向 `TeamWin/android_device_qcom_twrp-common`（android-11），
   `build.sh` / workflow 会补 clone 到 `device/qcom/twrp-common`。
3. `TW_Y_OFFSET=51` / `TW_H_OFFSET=-51` 是这块 1080×2220 屏的编译期常量，别换成别机型的值。
4. `BOARD_SYSTEMIMAGE_PARTITION_SIZE=4G` 只影响构建 system 镜像，与 recovery 无关；
   真要出 5G 重分区后的 system 镜像再改。