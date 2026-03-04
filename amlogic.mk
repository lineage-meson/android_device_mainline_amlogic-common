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

# Shipping API
PRODUCT_SHIPPING_API_LEVEL := 36

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(AMLOGIC_COMMON_PATH)
