#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from mainline/common
include device/mainline/common/BoardConfigMainlineCommon.mk

# Boot parameters
AMLOGIC_ANDROIDBOOT_PARAMS :=
ifneq ($(TARGET_SELINUX_ENFORCE), true)
AMLOGIC_ANDROIDBOOT_PARAMS += androidboot.selinux=permissive
endif

AMLOGIC_KERNEL_PARAMS := \
    console=ttyAML0,115200

# Platform
TARGET_BOARD_PLATFORM := amlogic

# Properties
TARGET_VENDOR_PROP += \
    $(AMLOGIC_COMMON_PATH)/properties/vendor.prop

# SELinux
BOARD_VENDOR_SEPOLICY_DIRS += \
    $(AMLOGIC_COMMON_PATH)/sepolicy/vendor
