
#
# Copyright (C) 2026 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from sm8650-common
$(call inherit-product, device/xiaomi/sm8850-common/common.mk)

# Recovery touch processing uses these libraries before vendor is mounted.
PRODUCT_PACKAGES += \
    libbinder.recovery \
    libhardware.recovery

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/etc/init.recovery.myron.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.myron.rc

# Call miuicamera
$(call inherit-product, device/xiaomi/myron-miuicamera/device.mk)

# Goodix loads the legacy performance client at runtime.
PRODUCT_PACKAGES += libqti-perfd-client

# Device-specific audio routing
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/audio/odm/resourcemanager_canoe_mtp.xml:$(TARGET_COPY_OUT_ODM)/etc/audio/sku_canoe/resourcemanager_canoe_mtp.xml \
    $(LOCAL_PATH)/configs/audio/resourcemanager_canoe_mtp.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_canoe/resourcemanager_canoe_mtp.xml \
    $(LOCAL_PATH)/configs/audio/audio_module_config_primary.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/audio_module_config_primary.xml

# Camera
PRODUCT_PACKAGES += \
    android.hardware.graphics.allocator-V1-ndk.vendor \
    vendor.qti.hardware.camera.offlinecamera-V2-ndk.vendor

# NXP StrongBox
PRODUCT_SOONG_NAMESPACES += hardware/nxp/keymint/generic
PRODUCT_PACKAGES += android.hardware.security.keymint3-service.strongbox.nxp

# Properties
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/properties/odm_CN.prop:$(TARGET_COPY_OUT_ODM)/etc/odm_CN.prop \
    $(LOCAL_PATH)/configs/properties/odm_GL.prop:$(TARGET_COPY_OUT_ODM)/etc/odm_GL.prop \
    $(LOCAL_PATH)/configs/properties/system_ext_CN.prop:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/system_ext_CN.prop \
    $(LOCAL_PATH)/configs/properties/system_ext_GL.prop:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/system_ext_GL.prop

# eUICC
PRODUCT_PACKAGES += \
    XiaomiEuicc \
    XiaomiEsimSwitcherResMyron

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.telephony.euicc.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/android.hardware.telephony.euicc.xml

# Sensors
PRODUCT_PACKAGES += \
    sensors.qsh_wrapper \
    sensors.xiaomi.v2 \
    sensor-notifier

# USB
PRODUCT_PACKAGES += usb_compositions.conf

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/usb/usb_compositions.conf:$(TARGET_COPY_OUT_ODM)/etc/usb_compositions.conf

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    hardware/qcom-caf/common/libqti-perfd-client \
    $(LOCAL_PATH)

# Overlays
PRODUCT_PACKAGES += \
    FrameworksResMyron \
    NfcOverlayMyron \
    SettingsOverlayMyron \
    SettingsProviderOverlayMyron \
    SystemUIResMyron \
    EuiccResMyron \
    WifiOverlayMyron

# Get non-open-source specific aspects
$(call inherit-product, vendor/xiaomi/myron/myron-vendor.mk)

# Dolby Atmos
$(call inherit-product, vendor/lunaris/dolby/dolby.mk)
