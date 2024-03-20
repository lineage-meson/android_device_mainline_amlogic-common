#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

AMLOGIC_COMMON_PATH := device/mainline/amlogic-common
AMLOGIC_COMMON_SOC_PATH := $(AMLOGIC_COMMON_PATH)/soc/$(TARGET_AMLOGIC_SOC_FAMILY)

# Inherit from mainline/common
$(call inherit-product, device/mainline/common/mainline_common.mk)

# Include the fragments
include $(AMLOGIC_COMMON_PATH)/optional/*/product.mk
include $(AMLOGIC_COMMON_SOC_PATH)/product.mk

# Architecture
TARGET_SUPPORTS_64_BIT_APPS ?= true

# Bluetooth
PRODUCT_PACKAGES += \
    android.hardware.bluetooth_le.prebuilt.xml

PRODUCT_PROPERTY_OVERRIDES += \
    bluetooth.core.gap.le.privacy.enabled=true \
    bluetooth.profile.asha.central.enabled=true \
    bluetooth.profile.a2dp.source.enabled=true \
    bluetooth.profile.avrcp.target.enabled=true \
    bluetooth.profile.bap.broadcast.assist.enabled=true \
    bluetooth.profile.bap.broadcast.source.enabled=true \
    bluetooth.profile.bap.unicast.client.enabled=true \
    bluetooth.profile.bas.client.enabled=true \
    bluetooth.profile.ccp.server.enabled=true \
    bluetooth.profile.csip.set_coordinator.enabled=true \
    bluetooth.profile.gatt.enabled=true \
    bluetooth.profile.hap.client.enabled=true \
    bluetooth.profile.hfp.ag.enabled=true \
    bluetooth.profile.hid.host.enabled=true \
    bluetooth.profile.mcp.server.enabled=true \
    bluetooth.profile.opp.enabled=true \
    bluetooth.profile.pan.nap.enabled=true \
    bluetooth.profile.pan.panu.enabled=true \
    bluetooth.profile.vcp.controller.enabled=true

# Factory reset protection
PRODUCT_PROPERTY_OVERRIDES += \
    ro.frp.pst=/dev/block/by-name/frp

# Firmware
PRODUCT_PACKAGES += \
    linux_firmware_meson-vdec

# Graphics allocator
TARGET_MINIGBM_PLATFORM := gbm_mesa

# Hdmi
PRODUCT_PROPERTY_OVERRIDES += \
    persist.sys.hdmi.keep_awake=false \
    ro.hdmi.device_type=4

# Init
PRODUCT_PACKAGES += \
    init.amlogic.rc \
    ueventd.amlogic.rc

$(call soong_config_set,mainline_common_libinit,set_properties_from,devicetree)

# Media
PRODUCT_PACKAGES += \
    media_profiles.xml

# Recovery
PRODUCT_COPY_FILES += \
   $(AMLOGIC_COMMON_PATH)/init/init.recovery.amlogic.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.amlogic.rc

# Services
PRODUCT_PACKAGES += \
    aml_device_cfg

# Shipping API
PRODUCT_SHIPPING_API_LEVEL := 36

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(AMLOGIC_COMMON_PATH)

# Storage
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

# Wifi
PRODUCT_PACKAGES += \
    android.hardware.wifi-service

PRODUCT_COPY_FILES += \
    $(AMLOGIC_COMMON_PATH)/wifi/p2p_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/p2p_supplicant_overlay.conf \
    $(AMLOGIC_COMMON_PATH)/wifi/wpa_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/wpa_supplicant_overlay.conf

PRODUCT_PROPERTY_OVERRIDES += \
	wifi.interface=wlan0 \
	wifi.supplicant_scan_interval=15
