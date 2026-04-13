#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifeq ($(TARGET_USB_INIT_SCRIPT),amlogic)

PRODUCT_PACKAGES += \
    init.amlogic.usb.rc

endif # TARGET_USB_INIT_SCRIPT
