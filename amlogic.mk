#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

AMLOGIC_COMMON_PATH := device/mainline/amlogic-common

# Inherit from mainline/common
$(call inherit-product, device/mainline/common/mainline_common.mk)

# Init
PRODUCT_PACKAGES += \
    init.amlogic.rc \
    ueventd.amlogic.rc

$(call soong_config_set,mainline_common_libinit,set_properties_from,devicetree)

# Shipping API
PRODUCT_SHIPPING_API_LEVEL := 36

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(AMLOGIC_COMMON_PATH)
