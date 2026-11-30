#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, device/xiaomi/annibale/device.mk)

WITH_GAPPS := false
INFINITY_BUILD_TYPE := UNOFFICIAL
INFINITY_MAINTAINER := ohamdash
TARGET_HAS_UDFPS := true
TARGET_INCLUDES_AUDIOFX := false
TARGET_EXCLUDES_EXTRA_RECOVERY_KEYS := true
$(call inherit-product, vendor/infinity/config/common_full_phone.mk)
$(call inherit-product, device/xiaomi/annibale-miuicamera/device.mk)

PRODUCT_PACKAGE_OVERLAYS += device/xiaomi/annibale/overlay-infinity
PRODUCT_ENFORCE_RRO_EXCLUDED_OVERLAYS += device/xiaomi/annibale/overlay-infinity

PRODUCT_NAME := infinity_annibale
PRODUCT_DEVICE := annibale
PRODUCT_BRAND := POCO
PRODUCT_MODEL := 2510DPC44G
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="annibale-user 16 BP2A.250605.031.A3 OS3.0.301.0.WPKMIXM release-keys" \
    BuildFingerprint="POCO/annibale_global/annibale:16/BP2A.250605.031.A3/OS3.0.301.0.WPKMIXM:user/release-keys"
