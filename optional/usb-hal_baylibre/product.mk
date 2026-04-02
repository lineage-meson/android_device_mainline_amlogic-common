#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifneq ($(filter baylibre,$(TARGET_USB_HAL) $(TARGET_USB_GADGET_HAL)),)

PRODUCT_VENDOR_PROPERTIES += \
    vendor.usb.controller=ff500000.usb \
    vendor.usb.typec.port=port0 \
    vendor.usb.affinity.big=3 \
    vendor.usb.affinity.medium=2

endif # TARGET_USB_HAL || TARGET_USB_GADGET_HAL
