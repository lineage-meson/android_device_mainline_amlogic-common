#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifeq ($(TARGET_THERMAL_HAL),baylibre)

ifneq ($(filter g12a g12b sm1,$(TARGET_AMLOGIC_SOC_FAMILY)),)
    TARGET_THERMAL_HARDWARE := g12
endif
TARGET_THERMAL_HARDWARE ?= generic

PRODUCT_VENDOR_PROPERTIES += \
    vendor.thermal.hardware=$(TARGET_THERMAL_HARDWARE)

endif # TARGET_THERMAL_HAL
