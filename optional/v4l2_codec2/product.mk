#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifeq ($(TARGET_MEDIA_C2_HAL),v4l2_codec2)

TARGET_V4L2_CODEC2_USE_EXAMPLE_CONFIGURATION := false

PRODUCT_COPY_FILES += \
    $(AMLOGIC_COMMON_PATH)/optional/v4l2_codec2/media_codecs_c2.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_c2.xml

PRODUCT_VENDOR_PROPERTIES += \
	ro.vendor.v4l2_codec2.decode_concurrent_instances=32

PRODUCT_VENDOR_PROPERTIES += \
    debug.stagefright.c2-poolmask=0x1f50000

endif # TARGET_MEDIA_C2_HAL
