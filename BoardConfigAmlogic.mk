#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Baseline Manifest, must be declared before any module manifests
DEVICE_MANIFEST_FILE ?= $(AMLOGIC_COMMON_PATH)/manifests/manifest.202504.xml

# Inherit from mainline/common
include device/mainline/common/BoardConfigMainlineCommon.mk

# Include the fragments
-include $(AMLOGIC_COMMON_PATH)/optional/*/board.mk
include $(AMLOGIC_COMMON_SOC_PATH)/board.mk

# Boot parameters
AMLOGIC_ANDROIDBOOT_PARAMS :=
AMLOGIC_ANDROIDBOOT_PARAMS += androidboot.load_modules_parallel=true
AMLOGIC_ANDROIDBOOT_PARAMS += androidboot.usbcontroller=ff400000.usb
ifneq ($(TARGET_SELINUX_ENFORCE), true)
AMLOGIC_ANDROIDBOOT_PARAMS += androidboot.selinux=permissive
endif

AMLOGIC_KERNEL_PARAMS := \
    console=ttyAML0,115200 \
    firmware_class.path=/vendor/firmware

# Display
TARGET_SCREEN_DENSITY ?= 320

# Kernel
BOARD_KERNEL_IMAGE_NAME := Image
TARGET_KERNEL_CONFIG := \
    gki_defconfig \
    amlogic_gki.config
TARGET_KERNEL_SOURCE := kernel/common/android16-6.12

# Kernel modules
BOARD_RECOVERY_KERNEL_MODULES_LOAD := \
    $(strip $(shell cat $(AMLOGIC_COMMON_PATH)/modprobe/modules.load))
BOARD_SYSTEM_KERNEL_MODULES_LOAD += \
    $(strip $(shell cat $(AMLOGIC_COMMON_PATH)/modprobe/system_dlkm.modules.load))
BOARD_SYSTEM_KERNEL_MODULES_BLOCKLIST_FILE := $(AMLOGIC_COMMON_PATH)/modprobe/system_dlkm.modules.blocklist
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(BOARD_RECOVERY_KERNEL_MODULES_LOAD)
BOARD_VENDOR_KERNEL_MODULES_LOAD := \
    $(strip $(shell cat $(AMLOGIC_COMMON_PATH)/modprobe/vendor_dlkm.modules.load))
BOOT_KERNEL_MODULES := $(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD)
RECOVERY_KERNEL_MODULES := $(BOARD_RECOVERY_KERNEL_MODULES_LOAD)
SYSTEM_KERNEL_MODULES := $(BOARD_SYSTEM_KERNEL_MODULES_LOAD)

# Platform
TARGET_BOARD_PLATFORM := amlogic

# Properties
TARGET_VENDOR_PROP += \
    $(AMLOGIC_COMMON_PATH)/properties/vendor.prop

# SELinux
BOARD_VENDOR_SEPOLICY_DIRS += \
    $(AMLOGIC_COMMON_PATH)/sepolicy/vendor

# Wifi
BOARD_WLAN_DEVICE := bcmdhd
BOARD_WPA_SUPPLICANT_PRIVATE_LIB := lib_driver_cmd_$(BOARD_WLAN_DEVICE)
BOARD_HOSTAPD_PRIVATE_LIB := lib_driver_cmd_$(BOARD_WLAN_DEVICE)
WIFI_HAL_INTERFACE_COMBINATIONS := {{{AP}, 1}}, {{{STA}, 1}}
