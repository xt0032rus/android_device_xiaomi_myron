#
# Copyright (C) 2024 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Keep Infinity version metadata populated when the lunch environment does not
# export INFINITY_BUILD.
ifeq ($(strip $(INFINITY_BUILD)),)
INFINITY_BUILD := $(patsubst infinity_%,%,$(TARGET_PRODUCT))
endif

# MiuiCamera is supplied by the device; omit the common Aperture package.
PRODUCT_NO_CAMERA := true

# Honor the selected variant before common product configuration is inherited.
WITH_GAPPS ?= true

TARGET_PROVIDES_FACE_UNLOCK_HAL := true

# Inherit some common Lineage stuff.
TARGET_PROVIDES_WFD := true
$(call inherit-product, vendor/infinity/config/common_full_phone.mk)

# Android generates ro.infinity.device from the product device name.
PRODUCT_PRODUCT_PROPERTIES := $(filter-out ro.infinity.device=%,$(PRODUCT_PRODUCT_PROPERTIES))

# Inherit from myron device.
$(call inherit-product, device/xiaomi/myron/device.mk)

## Device identifier
PRODUCT_DEVICE := myron
PRODUCT_NAME := infinity_myron
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := 25102RKBEC
PRODUCT_MANUFACTURER := Xiaomi

TARGET_ENABLE_BLUR := true
TARGET_BOOT_ANIMATION_RES := 1080
TARGET_HAS_UDFPS := true
TARGET_DISABLE_EPPE := true

INFINITY_MAINTAINER := xt0032rus

# Independent OTA feeds for the maintainer's unofficial builds.
ifneq ($(INFINITY_BUILD_TYPE),OFFICIAL)
ifeq ($(WITH_GAPPS),true)
PRODUCT_PACKAGES += UpdaterMyronGAppsOverlay
else
PRODUCT_PACKAGES += UpdaterMyronVanillaOverlay
endif
endif

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="myron-user 17 CP2A.260605.016 OS4.0.8.0.XPMCNXM release-keys" \
    BuildFingerprint=Redmi/myron/miproduct:17/CP2A.260605.016/OS4.0.8.0.XPMCNXM:user/release-keys \
    DeviceName=myron \
    DeviceProduct=myron \
    SystemDevice=missi \
    SystemName=missi
