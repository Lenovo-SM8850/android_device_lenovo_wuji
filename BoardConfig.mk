#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/lenovo/wuji

# Include the common OEM chipset BoardConfig.
include device/lenovo/sm8850-common/BoardConfigCommon.mk

# Assert
TARGET_OTA_ASSERT_DEVICE := wuji,TB324ZC

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := wuji_prc_consumer_5G

# Camera
include device/lenovo/zuicamera/BoardConfig.mk
include vendor/lenovo/zuicamera/wuji/BoardConfigVendor.mk

# Display
TARGET_SCREEN_DENSITY := 360

# Kernel
BOOT_KERNEL_MODULES += libarc4.ko rfkill.ko

# Kernel modules
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),debugcc-alor.ko,\
    camcc-chora.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),qcom_lpm.ko,\
    debugcc-chora.ko \
    gpucc-chora.ko \
    qcom-cpufreq-hw-debug.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),haptic.ko,\
    sgm.ko \
    gt9976n_thp_core.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),hqsysfs.ko,\
    gf_tee.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),pci-msm-drv.ko,\
    sar_swtp.ko \
    nvmem_qfprom.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),qptf.ko,\
    lenovo_poweroff_charger_thermal.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),qcom_pil_info.ko,\
    qpnp-lcdb-regulator.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),qcom_dynamic_ramoops.ko,\
    qcom_cpuss_sleep_stats.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),fsa4480_i2c.ko,\
    wcd_usbss_i2c.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),spi-msm-geni.ko,\
    core_hang_detect.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),nb7vpq904m.ko,\
    phy-msm-snps-hs.ko \
    phy-msm-snps-eusb2.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),gh_ctrl.ko,\
    qcom-spmi-wled.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),lpass_bt_swr_dlkm.ko,\
    wcd937x_dlkm.ko \
    wcd937x_slave_dlkm.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),camera.ko,\
    wl2868c.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),goodix_ts.ko,\
    qts.ko)
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD),evacc-canoe.ko,\
    dispcc-chora.ko)
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD),gdsc-regulator.ko,\
    gcc-chora.ko)
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD),videocc-canoe.ko,\
    tcsrcc-chora.ko)
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD),clk-scmi.ko,\
    videocc-chora.ko)
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD),msm_gpi.ko,\
    qcom-cpufreq-hw.ko)
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD),qcom_scmi_vendor.ko,\
    kryo_arm64_edac.ko)
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD),qnoc-qos.ko,\
    qnoc-chora.ko)
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD),pinctrl-canoe.ko,\
    phy-qcom-ufs-qmp-v4-crow.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),evacc-canoe.ko,\
    dispcc-chora.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),gdsc-regulator.ko,\
    gcc-chora.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),videocc-canoe.ko,\
    tcsrcc-chora.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),clk-scmi.ko,\
    videocc-chora.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),msm_gpi.ko,\
    qcom-cpufreq-hw.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),qcom_scmi_vendor.ko,\
    kryo_arm64_edac.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),qnoc-qos.ko,\
    qnoc-chora.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),pinctrl-canoe.ko,\
    phy-qcom-ufs-qmp-v4-crow.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),debugcc-alor.ko,\
    camcc-chora.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),qcom_lpm.ko,\
    debugcc-chora.ko \
    gpucc-chora.ko \
    qcom-cpufreq-hw-debug.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),haptic.ko,\
    sgm.ko \
    wl2868c.ko \
    gt9976n_thp_core.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),hqsysfs.ko,\
    gf_tee.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),nvmem_qfprom.ko,\
    sar_swtp.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),qptf.ko,\
    lenovo_poweroff_charger_thermal.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),qcom_pil_info.ko,\
    qpnp-lcdb-regulator.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),qcom_dynamic_ramoops.ko,\
    qcom_cpuss_sleep_stats.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),spi-msm-geni.ko,\
    core_hang_detect.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),nb7vpq904m.ko,\
    phy-msm-snps-hs.ko \
    phy-msm-snps-eusb2.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),gh_ctrl.ko,\
    qcom-spmi-wled.ko)

# Properties
TARGET_PRODUCT_PROP += $(DEVICE_PATH)/properties/product.prop
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/properties/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/properties/vendor.prop

# RIL
ENABLE_VENDOR_RIL_SERVICE := true

# Security
BOOT_SECURITY_PATCH := 2026-12-05
VENDOR_SECURITY_PATCH := $(BOOT_SECURITY_PATCH)

# SEPolicy
SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/public
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/private
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# Verified Boot
BOARD_AVB_BOOT_ROLLBACK_INDEX := 1796428800
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX := 1796428800

# Include the proprietary files BoardConfig.
include vendor/lenovo/wuji/BoardConfigVendor.mk
