#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from aito device
$(call inherit-product, device/motorola/aito/device.mk)

# Inherit some common Lineage stuff.
# Note: crDroid maps the vendor/lineage path to crdroidandroid/android_vendor_crdroid,
# so this resolves to crDroid's config, not LineageOS's.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_DEVICE := aito
PRODUCT_NAME := lineage_aito
PRODUCT_BRAND := motorola
PRODUCT_MODEL := motorola razr 60 (2025)
PRODUCT_MANUFACTURER := motorola

PRODUCT_GMS_CLIENTID_BASE := android-motorola

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="aito_g_sys-user 16 W1VCS36M.14-20-19-7 45d3dc release-keys" \
    BuildFingerprint=motorola/aito_g_sys/scout:16/W1VCS36M.14-20-19-7/45d3dc:user/release-keys
