#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifneq ($(TARGET_NO_BOOTLOADER),true)
ifneq ($(TARGET_BOOTLOADER_CFG),)

define read-device-cfg
$(strip $(shell sed -n 's/^$(1)=//p' $(TARGET_BOOTLOADER_CFG)))
endef

## Externally influenced variables
BOOTLOADER_DEFCONFIG := $(call read-device-cfg,BOOTLOADER_DEFCONFIG)
BOOTLOADER_FIP := $(call read-device-cfg,BOOTLOADER_FIP)
BOOTLOADER_FIP_SRC := external/amlogic-fip
BOOTLOADER_SRC := $(TARGET_BOOTLOADER_SOURCE)

# Prebuilt tools
BUILD_TOOLS_FIP_GEN := generate-fip
BUILD_TOOLS_PATH_OVERRIDE := \
    $(HOST_OUT_EXECUTABLES) \
    $(BUILD_TOP)/prebuilts/build-tools/$(HOST_PREBUILT_TAG)/bin \
    $(TARGET_KERNEL_CLANG_PATH)/bin \
    $(BUILD_TOP)/prebuilts/gcc/$(HOST_PREBUILT_TAG)/aarch64/aarch64-linux-gnu-9.3/bin \
    $(BUILD_TOP)/$(AMLOGIC_COMMON_PATH)/build/tools
BUILD_TOOLS_PATH_OVERRIDE := $(subst $(space),:,$(strip $(BUILD_TOOLS_PATH_OVERRIDE)))

# Task to build U-Boot bootloader
BOOTLOADER_IMAGE := u-boot.bin
BOOTLOADER_OUT := $(TARGET_OUT_INTERMEDIATES)/BOOTLOADER_OBJ
BOOTLOADER_CONFIG := $(BOOTLOADER_OUT)/.config
BOOTLOADER_BIN := $(BOOTLOADER_OUT)/$(BOOTLOADER_IMAGE)
BOOTLOADER_FLAGS := \
    CROSS_COMPILE=aarch64-buildroot-linux-gnu- \
    HOSTCC=clang \
    -j$(shell getconf _NPROCESSORS_ONLN)
BOOTLOADER_FLAGS := $(strip $(BOOTLOADER_FLAGS))

$(BOOTLOADER_OUT):
	$(hide) @mkdir -p $(BOOTLOADER_OUT)

$(BOOTLOADER_CONFIG): $(BOOTLOADER_OUT)
	$(hide) PATH=$(BUILD_TOOLS_PATH_OVERRIDE):$$PATH $(KERNEL_MAKE_CMD) \
		-C $(BOOTLOADER_SRC) O=$(BUILD_TOP)/$(BOOTLOADER_OUT) \
		$(BOOTLOADER_FLAGS) $(BOOTLOADER_DEFCONFIG) 

$(BOOTLOADER_BIN): $(BOOTLOADER_CONFIG)
	$(hide) PATH=$(BUILD_TOOLS_PATH_OVERRIDE):$$PATH $(KERNEL_MAKE_CMD) \
		-C $(BOOTLOADER_SRC) O=$(BUILD_TOP)/$(BOOTLOADER_OUT) \
		$(BOOTLOADER_FLAGS) $(BOOTLOADER_IMAGE)

$(INSTALLED_BOOTLOADER_TARGET): $(BOOTLOADER_BIN)
	$(hide) @mkdir -p $(BOOTLOADER_OUT)/tmp
	$(hide) PATH=$(BUILD_TOOLS_PATH_OVERRIDE):$$PATH $(BUILD_TOOLS_FIP_GEN) \
		$(BOOTLOADER_FIP_SRC)/$(BOOTLOADER_FIP) $(BOOTLOADER_BIN) $(BOOTLOADER_OUT)/tmp
	$(hide) mv $(BOOTLOADER_OUT)/tmp/$(BOOTLOADER_IMAGE) $@
	$(hide) rm -rf $(BOOTLOADER_OUT)/tmp

.PHONY: aml_bootloader
aml_bootloader: $(INSTALLED_BOOTLOADER_TARGET)

droidcore: aml_bootloader
$(call dist-for-goals, dist_files, $(INSTALLED_BOOTLOADER_TARGET))

endif # TARGET_BOOTLOADER_CFG
endif # TARGET_NO_BOOTLOADER
