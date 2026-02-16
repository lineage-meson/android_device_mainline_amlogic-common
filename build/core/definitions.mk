#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Bootloader
ifneq ($(TARGET_NO_BOOTLOADER),true)
INSTALLED_BOOTLOADER_TARGET := $(PRODUCT_OUT)/u-boot.bin
endif # TARGET_BOOTLOADER_SOURCE
