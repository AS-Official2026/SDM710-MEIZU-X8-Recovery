#!/usr/bin/env bash
#
# 把本仓库的 device/meizu/m1852 装进 TWRP-12.1 源码树，编出 64MB 的 recovery.img
#
# 用法：
#   ./build.sh                                  # 默认用 TWRP 12.1 manifest
#   RECOVERY_MANIFEST=<url> RECOVERY_BRANCH=<branch> ./build.sh
#   LUNCH_TARGET=twrp_m1852-eng ./build.sh      # 只编纯 TWRP（不套 skyward 产品名）
#
# 可选环境变量：
#   WORK      源码目录（默认 ~/twrp-m1852）
#   OUT       产物目录（默认 本脚本同级的 out/）
#   JOBS      并行数（默认 nproc）
#   TREE      设备树路径（默认 本脚本同级的 device/meizu/m1852）
#
# 依赖：git rsync repo python3 make，>=16G 内存，>=150G 空闲磁盘（源码 ~40G，out ~30G）
#
set -euo pipefail

# 默认就是已经验证过的 TWRP 12.1 manifest；github 直连不通时可用 ghfast.top 代理包一层
RECOVERY_MANIFEST="${RECOVERY_MANIFEST:-https://github.com/minimal-manifest-twrp/platform_manifest_twrp_aosp.git}"
RECOVERY_BRANCH="${RECOVERY_BRANCH:-twrp-12.1}"
MIRROR="${MIRROR:-}"                 # 例：https://ghfast.top/https://github.com/...
LUNCH_TARGET="${LUNCH_TARGET:-skyward_m1852-eng}"
HERE="$(cd "$(dirname "$0")" && pwd)"
WORK="${WORK:-$HOME/twrp-m1852}"
TREE="${TREE:-$HERE/device/meizu/m1852}"
OUT="${OUT:-$HERE/out}"
JOBS="${JOBS:-$(nproc)}"

if [ -n "$MIRROR" ]; then
  RECOVERY_MANIFEST="$(echo "$RECOVERY_MANIFEST" | sed "s#https://github.com/#$MIRROR#")"
fi

need() { command -v "$1" >/dev/null 2>&1 || { echo "缺少命令：$1"; exit 1; }; }
need git
need rsync
need python3
need repo || { echo "缺少 repo：sudo apt install repo （或见 tuna 镜像帮助）"; exit 1; }
[ -d "$TREE" ] || { echo "设备树不存在：$TREE"; exit 1; }

mem_gb=$(( $(awk '/MemTotal/{print $2}' /proc/meminfo) / 1024 / 1024 ))
disk_gb=$(df -B1G --output=avail "$WORK" 2>/dev/null | tail -1 | tr -dc '0-9')
echo ">> RAM ${mem_gb}G / 磁盘可用 ${disk_gb:-?}G / 并行 ${JOBS}"
echo ">> manifest: $RECOVERY_MANIFEST (branch: $RECOVERY_BRANCH)"
[ "$mem_gb" -lt 8 ]  && echo "!! 警告：<8G 内存几乎必然 OOM（至少 16G，或 JOBS=4 并加 swap）"
[ "${disk_gb:-999}" -lt 120 ] && echo "!! 警告：<120G 空闲，repo sync + 编译很可能写满"

mkdir -p "$WORK" "$OUT"
cd "$WORK"

if [ ! -d .repo ]; then
  echo ">> repo init"
  repo init -u "$RECOVERY_MANIFEST" -b "$RECOVERY_BRANCH" --depth=1 --no-clone-bundle
fi

echo ">> repo sync"
repo sync -c -j8 --force-sync --no-clone-bundle --no-tags

echo ">> 安装设备树"
mkdir -p device/meizu
rsync -a --delete --exclude '.git' --exclude '.github' --exclude 'out' "$TREE/" device/meizu/m1852/

# twrp.dependencies 指向 TeamWin/android_device_qcom_twrp-common；manifest 里通常已经拉下来了，
# 没有的话手工补一个 symlink，避免 lunch 时找不到 qcom decrypt 的公共模块。
if [ -d device/qcom/twrp-common ]; then
  echo ">> device/qcom/twrp-common 已存在"
else
  echo "!! 没找到 device/qcom/twrp-common，若编报错请 clone:"
  echo "   git clone https://github.com/TeamWin/android_device_qcom_twrp-common -b android-11 device/qcom/twrp-common"
fi

echo ">> lunch $LUNCH_TARGET"
set +u
source build/envsetup.sh
lunch "$LUNCH_TARGET"
set -u

echo ">> 编译 recoveryimage"
mka recoveryimage -j"$JOBS"

IMG="out/target/product/m1852/recovery.img"
[ -f "$IMG" ] || { echo "!! 未生成 $IMG（看上面的报错）"; exit 1; }

STAMP="$(date +%Y%m%d-%H%M)"
cp "$IMG" "$OUT/recovery-m1852-$STAMP.img"
cd "$OUT"
sha256sum "recovery-m1852-$STAMP.img" > "recovery-m1852-$STAMP.img.sha256"
echo ">> 完成：$OUT/recovery-m1852-$STAMP.img ($(du -h "recovery-m1852-$STAMP.img" | cut -f1))"
cat "recovery-m1852-$STAMP.img.sha256"