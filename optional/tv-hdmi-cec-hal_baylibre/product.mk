#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifeq ($(TARGET_TV_HDMI_CEC_HAL),baylibre)

PRODUCT_PROPERTY_OVERRIDES += \
    ro.hdmi.cec_device_types=playback_device

endif # TARGET_TV_HDMI_CEC_HAL
