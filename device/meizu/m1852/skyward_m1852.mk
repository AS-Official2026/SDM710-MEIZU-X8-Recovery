#
# Skyward recovery product for Meizu X8 (M1852)
# 基于 _research/x_MZrec 里那份 OrangeFox 12.1 (MoKee 2020-2022) 设备树，
# 只把「恢复环境公共配置」的来源做成自适应：优先 Skyward，其次 TWRP。
# 其余硬件相关配置（内核/DTB/fstab/twrp.flags/解密库）与 fox 树完全一致。
#

# Release name
PRODUCT_RELEASE_NAME := m1852

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)

# Inherit from common AOSP config
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

# Installs gsi keys into ramdisk, to boot a GSI with verified boot.
$(call inherit-product, $(SRC_TARGET_DIR)/product/gsi_keys.mk)

# ---- 恢复环境公共配置（自适应） ----------------------------------------
# Skyward 若是 TWRP-12.1 的 fork，常见布局是 vendor/skyward/config/common.mk；
# 找不到就退回 vendor/twrp/config/common.mk（TWRP 12.1 minimal manifest）。
# 如果你的 manifest 用的是别的目录（比如 vendor/recovery），直接把下面三行改掉即可。
SKYWARD_COMMON_MK := vendor/skyward/config/common.mk
TWRP_COMMON_MK    := vendor/twrp/config/common.mk

ifeq ($(wildcard $(SKYWARD_COMMON_MK)),)
  ifeq ($(wildcard $(TWRP_COMMON_MK)),)
    $(error "既没有 $(SKYWARD_COMMON_MK) 也没有 $(TWRP_COMMON_MK)：请把 SKYWARD_COMMON_MK 改成你 manifest 里的实际路径")
  else
    $(warning "Skyward common.mk 不存在，回退到 $(TWRP_COMMON_MK)")
    $(call inherit-product, $(TWRP_COMMON_MK))
  endif
else
  $(call inherit-product, $(SKYWARD_COMMON_MK))
endif
# ----------------------------------------------------------------------

# Device specific configs
$(call inherit-product, device/meizu/m1852/device.mk)

## Device identifier. This must come after all inclusions
PRODUCT_DEVICE := m1852
PRODUCT_NAME := skyward_m1852
PRODUCT_BRAND := Meizu
PRODUCT_MANUFACTURER := Meizu
PRODUCT_MODEL := X8
