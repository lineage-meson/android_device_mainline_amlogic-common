#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifeq ($(TARGET_GRAPHICS),mesa)

BOARD_MESA3D_GALLIUM_DRIVERS += panfrost
BOARD_MESA3D_VULKAN_DRIVERS += panfrost
BOARD_MESA3D_MESON_ARGS += \
  -Dprecomp-compiler=system \
  -Dspirv-tools=disabled

endif # TARGET_GRAPHICS
