#
# Copyright (C) 2026 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/xiaomi/myron
TARGET_OPT_IN_OSS_KERNEL := true

# Inherit from sm8850-common
include device/xiaomi/sm8850-common/BoardConfigCommon.mk

SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/private

# Inherit miuicam
include device/xiaomi/myron-miuicamera/BoardConfig.mk

# Display
TARGET_SCREEN_DENSITY := 520

# Kernel workaround
# Entering cluster-pd2 on SM8850 causes a resume failure with SME enabled.
BOARD_KERNEL_CMDLINE += arm64.nosme
BOARD_VENDOR_KERNEL_MODULES_LOAD += \
    tfa98xx_dlkm.ko \
    nxp-nci.ko \
    sc96281_comp.ko \
    focaltech_touch_3683.ko

# The recovery ramdisk must bring up the touch controller before /odm is mounted.
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD += \
    xiaomi_touch.ko \
    qts.ko \
    sc96281_comp.ko \
    focaltech_touch_3683.ko
BOOT_KERNEL_MODULES += \
    xiaomi_touch.ko \
    qts.ko \
    sc96281_comp.ko \
    focaltech_touch_3683.ko

TARGET_SYSTEM_EXT_PROP += $(DEVICE_PATH)/configs/properties/system_ext.prop
TARGET_ODM_PROP += $(DEVICE_PATH)/configs/properties/odm.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/configs/properties/vendor.prop
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/configs/properties/system.prop

# Platform
BOOT_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)
VENDOR_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)

# Inherit from the proprietary version
include vendor/xiaomi/myron/BoardConfigVendor.mk
# Dolby Atmos
include vendor/lunaris/dolby/BoardConfigDolby.mk
