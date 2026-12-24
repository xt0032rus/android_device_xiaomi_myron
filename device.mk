
#
# Copyright (C) 2026 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from sm8650-common
# Enable the Novatek D2 display enhancement service and settings.
TARGET_USES_NOVATEK_VISDISPLAY := true

$(call inherit-product, device/xiaomi/sm8850-common/common.mk)

# Recovery touch processing uses these libraries before vendor is mounted.
PRODUCT_PACKAGES += \
    libbinder.recovery \
    libhardware.recovery \
    libjsoncpp.recovery \
    libmisight.recovery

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
    $(LOCAL_PATH)/configs/audio/audio_module_config_primary.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/audio_module_config_primary.xml \
    $(LOCAL_PATH)/configs/audio/odm/dax-default.xml:$(TARGET_COPY_OUT_ODM)/etc/dolby/dax-default.xml \
    $(LOCAL_PATH)/configs/audio/odm/dax-default.xml:$(TARGET_COPY_OUT_VENDOR)/etc/dolby/dax-default.xml

# Camera
PRODUCT_PACKAGES += \
    android.hardware.graphics.allocator-V1-ndk.vendor \
    vendor.qti.hardware.camera.offlinecamera-V2-ndk.vendor

# NXP Weaver
PRODUCT_PACKAGES += android.hardware.weaver2-service.nxp

# Properties
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/properties/odm_CN.prop:$(TARGET_COPY_OUT_ODM)/etc/odm_CN.prop \
    $(LOCAL_PATH)/configs/properties/odm_GL.prop:$(TARGET_COPY_OUT_ODM)/etc/odm_GL.prop \
    $(LOCAL_PATH)/configs/properties/system_ext_CN.prop:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/system_ext_CN.prop \
    $(LOCAL_PATH)/configs/properties/system_ext_GL.prop:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/system_ext_GL.prop

# MiFace provides the AIDL face HAL. Declare the framework feature separately
# because TARGET_PROVIDES_FACE_UNLOCK_HAL skips the generic FaceUnlock package.
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.biometrics.face.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/android.hardware.biometrics.face.xml

# eUICC
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/etc/init.myron.rc:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/init/init.myron.rc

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
    SecureElementResMyron \
    EuiccResMyron \
    WifiOverlayMyron

# Get non-open-source specific aspects
$(call inherit-product, vendor/xiaomi/myron/myron-vendor.mk)

# Bose audio policy and its scenario registry
PRODUCT_PACKAGES += libaudiopolicymanagercustom
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/audio/audio_effects_config.json:$(TARGET_COPY_OUT_ODM)/etc/audio/audio_effects_config.json \
    $(LOCAL_PATH)/configs/audio/audio_app_registry.xml:$(TARGET_COPY_OUT_ODM)/etc/audio/audio_app_registry.xml

# MiSound and Bose speaker processing
PRODUCT_ODM_PROPERTIES += \
    ro.audio.spatializer_enabled=true \
    ro.vendor.audio.bose.effect.enable=true \
    persist.vendor.audio.supereffect.enable=true \
    vendor.audio.effect_policy.support=true \
    persist.vendor.audio.cinema.support=true \
    vendor.audio.mute.delay.us=50000 \
    vendor.audio.unmute.delay.us=300000 \
    vendor.audio.start.boost=true \
    persist.vendor.audio.spf_restart=true \
    ro.vendor.audio.hifi.config=13 \
    ro.vendor.audio.clean_speaker=true

# Dolby Atmos
PRODUCT_SYSTEM_PROPERTIES += persist.sys.xiaomi.audio_engine=0
PRODUCT_ODM_PROPERTIES += ro.vendor.dolby.dap_bypassed_on_tiny_volume=false
$(call inherit-product, vendor/lunaris/dolby/dolby.mk)

ifeq ($(TARGET_USES_NOVATEK_VISDISPLAY),true)
# Novatek D2 DQE & firmware
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/novatek/dqe/1280x2772.raw:$(TARGET_COPY_OUT_ODM)/etc/dqe/1280x2772.raw \
    $(LOCAL_PATH)/novatek/dqe/ASICPCC.xml:$(TARGET_COPY_OUT_ODM)/etc/dqe/ASICPCC.xml \
    $(LOCAL_PATH)/novatek/dqe/ASICPanel.xml:$(TARGET_COPY_OUT_ODM)/etc/dqe/ASICPanel.xml \
    $(LOCAL_PATH)/novatek/dqe/ASICScene.xml:$(TARGET_COPY_OUT_ODM)/etc/dqe/ASICScene.xml \
    $(LOCAL_PATH)/novatek/dqe/ICSelfCheckItem.xml:$(TARGET_COPY_OUT_ODM)/etc/dqe/ICSelfCheckItem.xml \
    $(LOCAL_PATH)/novatek/dqe/NvtFactoryTest.xml:$(TARGET_COPY_OUT_ODM)/etc/dqe/NvtFactoryTest.xml \
    $(LOCAL_PATH)/novatek/dqe/TouchGameInfo.xml:$(TARGET_COPY_OUT_ODM)/etc/dqe/TouchGameInfo.xml \
    $(LOCAL_PATH)/novatek/dqe/TouchGameInfo_1472x3200.xml:$(TARGET_COPY_OUT_ODM)/etc/dqe/TouchGameInfo_1472x3200.xml \
    $(LOCAL_PATH)/novatek/dqe/TouchGameInfo_1478x3200.xml:$(TARGET_COPY_OUT_ODM)/etc/dqe/TouchGameInfo_1478x3200.xml \
    $(LOCAL_PATH)/novatek/dqe/parameter_config.ini:$(TARGET_COPY_OUT_ODM)/etc/dqe/parameter_config.ini \
    $(LOCAL_PATH)/novatek/dqe/video_parameter_config.ini:$(TARGET_COPY_OUT_ODM)/etc/dqe/video_parameter_config.ini \
    $(LOCAL_PATH)/novatek/dqe/whitelist_app.json:$(TARGET_COPY_OUT_ODM)/etc/dqe/whitelist_app.json \
    $(LOCAL_PATH)/novatek/firmware/3dlut9_00000001.bin:$(TARGET_COPY_OUT_ODM)/firmware/3dlut9_00000001.bin \
    $(LOCAL_PATH)/novatek/firmware/3dlut9_00000002.bin:$(TARGET_COPY_OUT_ODM)/firmware/3dlut9_00000002.bin \
    $(LOCAL_PATH)/novatek/firmware/3dlut9_00000003.bin:$(TARGET_COPY_OUT_ODM)/firmware/3dlut9_00000003.bin \
    $(LOCAL_PATH)/novatek/firmware/3dlut9_00000004.bin:$(TARGET_COPY_OUT_ODM)/firmware/3dlut9_00000004.bin \
    $(LOCAL_PATH)/novatek/firmware/3dlut9_00000005.bin:$(TARGET_COPY_OUT_ODM)/firmware/3dlut9_00000005.bin \
    $(LOCAL_PATH)/novatek/firmware/3dlut9_00000006.bin:$(TARGET_COPY_OUT_ODM)/firmware/3dlut9_00000006.bin \
    $(LOCAL_PATH)/novatek/firmware/asic_panel.bin:$(TARGET_COPY_OUT_ODM)/firmware/asic_panel.bin \
    $(LOCAL_PATH)/novatek/firmware/asic_pcc.bin:$(TARGET_COPY_OUT_ODM)/firmware/asic_pcc.bin \
    $(LOCAL_PATH)/novatek/firmware/maincode.bin:$(TARGET_COPY_OUT_ODM)/firmware/maincode.bin \
    $(LOCAL_PATH)/novatek/firmware/nn_00000000.bin:$(TARGET_COPY_OUT_ODM)/firmware/nn_00000000.bin \
    $(LOCAL_PATH)/novatek/firmware/nn_00000001.bin:$(TARGET_COPY_OUT_ODM)/firmware/nn_00000001.bin \
    $(LOCAL_PATH)/novatek/firmware/nn_00000002.bin:$(TARGET_COPY_OUT_ODM)/firmware/nn_00000002.bin \
    $(LOCAL_PATH)/novatek/firmware/nn_00000003.bin:$(TARGET_COPY_OUT_ODM)/firmware/nn_00000003.bin \
    $(LOCAL_PATH)/novatek/firmware/nn_00000004.bin:$(TARGET_COPY_OUT_ODM)/firmware/nn_00000004.bin \
    $(LOCAL_PATH)/novatek/firmware/nn_00000005.bin:$(TARGET_COPY_OUT_ODM)/firmware/nn_00000005.bin \
    $(LOCAL_PATH)/novatek/firmware/nn_00000006.bin:$(TARGET_COPY_OUT_ODM)/firmware/nn_00000006.bin \
    $(LOCAL_PATH)/novatek/firmware/nn_00000007.bin:$(TARGET_COPY_OUT_ODM)/firmware/nn_00000007.bin \
    $(LOCAL_PATH)/novatek/firmware/nn_00000008.bin:$(TARGET_COPY_OUT_ODM)/firmware/nn_00000008.bin \
    $(LOCAL_PATH)/novatek/firmware/nn_00000009.bin:$(TARGET_COPY_OUT_ODM)/firmware/nn_00000009.bin \
    $(LOCAL_PATH)/novatek/firmware/nn_02000000.bin:$(TARGET_COPY_OUT_ODM)/firmware/nn_02000000.bin \
    $(LOCAL_PATH)/novatek/firmware/nn_03000000.bin:$(TARGET_COPY_OUT_ODM)/firmware/nn_03000000.bin \
    $(LOCAL_PATH)/novatek/firmware/nn_12000000.bin:$(TARGET_COPY_OUT_ODM)/firmware/nn_12000000.bin \
    $(LOCAL_PATH)/novatek/firmware/paneldata_0x00000032.bin:$(TARGET_COPY_OUT_ODM)/firmware/paneldata_0x00000032.bin \
    $(LOCAL_PATH)/novatek/firmware/paneldata_0x00000036.bin:$(TARGET_COPY_OUT_ODM)/firmware/paneldata_0x00000036.bin \
    $(LOCAL_PATH)/novatek/firmware/paneldata_0x00000042.bin:$(TARGET_COPY_OUT_ODM)/firmware/paneldata_0x00000042.bin \
    $(LOCAL_PATH)/novatek/firmware/paneldata_0x10000032.bin:$(TARGET_COPY_OUT_ODM)/firmware/paneldata_0x10000032.bin \
    $(LOCAL_PATH)/novatek/firmware/pq_00000000.bin:$(TARGET_COPY_OUT_ODM)/firmware/pq_00000000.bin \
    $(LOCAL_PATH)/novatek/firmware/pq_global_00000000.bin:$(TARGET_COPY_OUT_ODM)/firmware/pq_global_00000000.bin

endif
