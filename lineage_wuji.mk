#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Wi-Fi Display, we ship our own WfdCommon
TARGET_PROVIDES_WFD := true

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from the device
$(call inherit-product, device/lenovo/wuji/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_tablet.mk)

PRODUCT_NAME := lineage_wuji
PRODUCT_DEVICE := wuji
PRODUCT_MANUFACTURER := LENOVO
PRODUCT_BRAND := Lenovo
PRODUCT_MODEL := TB324ZC

PRODUCT_GMS_CLIENTID_BASE := android-lenovo

PRODUCT_CHARACTERISTICS := tablet

PRODUCT_SYSTEM_NAME := TB324ZC_PRC
PRODUCT_SYSTEM_DEVICE := TB324ZC

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="TB324ZC-user 17 CQ2A.260712.001 eng.builds release-keys" \
    BuildFingerprint=Lenovo/TB324ZC_PRC/TB324ZC:17/CQ2A.260712.001/ZUXOS_2.5.10.155_261210_PRC:user/release-keys \
    BuildFlavor=qssi_64-user \
    BuildHostname=hq-wh-slave-2-062 \
    BuildId=CQ2A.260712.001 \
    BuildSystemFingerprint=Lenovo/TB324ZC_PRC/TB324ZC:17/CQ2A.260712.001/ZUXOS_2.5.10.155_261210_PRC:user/release-keys \
    BuildUsername=buildslave \
    DeviceName=TB324ZC \
    DeviceProduct=TB324ZC_PRC

PRODUCT_PRODUCT_PROPERTIES += \
    ro.product.name=TB324ZC_PRC
