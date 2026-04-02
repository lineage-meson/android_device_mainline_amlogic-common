#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# SoC - keep this on top
include device/mainline/amlogic-common/soc/aml_defs.mk
ifeq ($(TARGET_AMLOGIC_SOC_FAMILY),)
    ifeq ($(TARGET_AMLOGIC_SOC),)
        $(error Please define either TARGET_AMLOGIC_SOC or TARGET_AMLOGIC_SOC_FAMILY)
    else
        ifneq ($(filter $(MESON_G12A_FAMILY),$(TARGET_AMLOGIC_SOC)),)
            TARGET_AMLOGIC_SOC_FAMILY := g12a
        else ifneq ($(filter $(MESON_G12B_FAMILY),$(TARGET_AMLOGIC_SOC)),)
            TARGET_AMLOGIC_SOC_FAMILY := g12b
        else ifneq ($(filter $(MESON_SM1_FAMILY),$(TARGET_AMLOGIC_SOC)),)
            TARGET_AMLOGIC_SOC_FAMILY := sm1
        else
            $(error Please add the SoC to this section)
        endif
    endif
endif

# Audio
TARGET_AUDIO_HAL := baylibre
TARGET_AUDIO_POLICY := baylibre

# Graphics
TARGET_GRAPHICS_ALLOCATOR_HAL ?= minigbm-upstream

# Health
TARGET_HAS_BATTERY ?= false

# HDMI
ifeq ($(PRODUCT_IS_ATV), true)
TARGET_TV_HDMI_CEC_HAL ?= baylibre
endif

# Media
TARGET_MEDIA_C2_HAL := v4l2_codec2

# Suspend
TARGET_SUPPORTS_SUSPEND := false

# Thermal
TARGET_THERMAL_HAL := baylibre

# USB
TARGET_SUPPORTS_USB_ACCESSORY_MODE := false
TARGET_USB_GADGET_HAL := baylibre
TARGET_USB_HAL := baylibre

# Inherit from mainline/common
include device/mainline/common/optional/options.mk

##### Do not add statements below the inherit in above unless necessary #####
