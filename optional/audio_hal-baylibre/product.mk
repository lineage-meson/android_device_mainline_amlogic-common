#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifeq ($(TARGET_AUDIO_HAL),baylibre)

PRODUCT_COPY_FILES += \
    $(AMLOGIC_COMMON_PATH)/optional/audio_hal-baylibre/mixer_controls.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_controls.xml

PRODUCT_PACKAGES += \
    HdmiAudioOverlay

# Mixer controls configuration file location
# Points to the Yukawa-specific mixer controls XML
PRODUCT_PROPERTY_OVERRIDES += \
    ro.vendor.audio.mixer.config=/vendor/etc/mixer_controls.xml

# Enable audio modules
PRODUCT_PROPERTY_OVERRIDES += \
    ro.vendor.audio.bluetooth.enabled=true \
    ro.vendor.audio.hdmi.enabled=true \
    ro.vendor.audio.rsubmix.enabled=true \
    ro.vendor.audio.usb.enabled=true

# Amlogic G12A supports up to 192kHz for HDMI
# 2048 frames @ 48kHz = ~42ms per period, 4 periods = ~170ms buffer
PRODUCT_PROPERTY_OVERRIDES += \
    ro.vendor.audio.default.sample_rate=48000 \
    ro.vendor.audio.hdmi.sample_rates=48000,96000,192000 \
    ro.vendor.audio.period_size=2048 \
    ro.vendor.audio.period_count=4

endif # TARGET_AUDIO_HAL
