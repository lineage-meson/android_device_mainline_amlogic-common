/*
 * SPDX-FileCopyrightText: The LineageOS Project
 * SPDX-License-Identifier: Apache-2.0
 */

#include <algorithm>
#include <fstream>
#include <iostream>
#include <string>
#include <unordered_map>
#include <vector>
#include <stdlib.h>
#include <array>

#include <android-base/properties.h>
#include <android-base/strings.h>

using android::base::SetProperty;
using android::base::StartsWith;

const std::string kDtCompatiblePath = "/sys/firmware/devicetree/base/compatible";

typedef struct device_info {
    std::string sound_card_model;
    bool bluetooth;
} device_info_t;

const std::unordered_map<std::string, device_info_t> kDeviceInfoMap = {
    // clang-format off

    // Amediatech
    {"x96-air", {"X96-AIR", true}},
    {"x96-air-gbit", {"X96-AIR", true}},
    {"x96-max", {"X96-MAX", true}},

    // Amlogic
    {"p200", {"P200", false}},
    {"p201", {"P201", false}},
    {"p212", {"S905X-P212", false}},
    {"p230", {"P230-Q200", false}},
    {"p231", {"P230-Q200", false}},
    {"p241", {"GXL-P241", false}},
    {"p271", {"P271", false}},
    {"p281", {"P230-Q200", false}},
    {"q200", {"P230-Q200", false}},
    {"q201", {"P230-Q200", false}},
    {"s400", {"AXG-S400", false}},
    {"u200", {"U200", false}},

    // Azw (Beelink)
    {"gsking-x", {"GSKING-X", true}},
    {"gt1-ultimate", {"P230-Q200", true}},
    {"gtking", {"GTKING-PRO", true}},

    // Bananapi
    {"bpi-cm4", {"MNT-REFORM2-BPI-CM4", true}},
    {"bpi-cm4io", {"BPI-CM4IO", true}},
    {"bpi-m2-pro", {"BPI-M2-PRO", true}},
    {"bpi-m2s", {"BPI-M2S", false}},
    {"bpi-m5", {"BPI-M5", false}},

    // Cyx
    {"a95xf3-air", {"A95XF3-AIR", true}},
    {"a95xf3-air-gbit", {"A95XF3-AIR", true}},

    // Dream
    {"dreambox-one", {"DREAMBOX", true}},
    {"dreambox-two", {"DREAMBOX", true}},

    // Freebox
    {"fbx8am", {"fbx8am", true}},

    // Friendlyarm
    {"nanopi-k2", {"NANOPI-K2", true}},

    // Haochuangyi
    {"h96-max", {"H96-MAX", true}},

    // Hardkernel (ODROID)
    {"odroid-c2", {"ODROID-C2", false}},
    {"odroid-c4", {"ODROID-C4", false}},
    {"odroid-go-ultra", {"Odroid GO Ultra", true}},
    {"odroid-hc4", {"ODROID-HC4", false}},
    {"odroid-n2", {"ODROID-N2", false}},
    {"odroid-n2-plus", {"ODROID-N2", false}},
    {"odroid-n2l", {"ODROID-N2L", false}},

    // Khadas
    {"vim", {"KHADAS-VIM", true}},
    {"vim2", {"KHADAS-VIM2", true}},
    {"vim3", {"KHADAS-VIM3", true}},
    {"vim3l", {"G12B-KHADAS-VIM3L", true}},

    // Kingnovel
    {"r-box-pro", {"RBOX-PRO", true}},

    // Libretech
    {"aml-a311d-cc", {"LC-ALTA", false}},
    {"aml-s805x-ac", {"LIBRETECH-AC", false}},
    {"aml-s905d-pc", {"LIBRETECH-PC", false}},
    {"aml-s905d3-cc", {"LC-SOLITUDE", false}},
    {"aml-s905x-cc", {"LIBRETECH-CC", false}},
    {"aml-s905x-cc-v2", {"LIBRETECH-CC-V2", false}},
    {"aml-s912-pc", {"LIBRETECH-PC", false}},

    // Minix
    {"neo-u9h", {"P230-Q200", true}},

    // Mntre
    {"reform2-cm4", {"MNT-REFORM2-BPI-CM4", true}},

    // Nexbox
    {"a1", {"NEXBOX-A1", true}},
    {"a95x", {"NEXBOX-A95X", true}},

    // Oranth
    {"tx3-mini", {"P230-Q200", true}},

    // Osmc
    {"vero4k", {"VERO4K", true}},
    {"vero4k-plus", {"P230-Q200", true}},

    // Phicomm
    {"n1", {"P230-Q200", true}},

    // Radxa
    {"zero", {"RADXA-ZERO", true}},
    {"zero2", {"RADXA-ZERO2", true}},

    // Seirobotics
    {"sei510", {"SEI510", true}},
    {"sei610", {"SEI610", true}},

    // Smartlabs
    {"sml5442tw", {"P230-Q200", true}},

    // Tronsmart
    {"vega-s95", {"VEGA-S95", true}},
    {"vega-s95-meta", {"VEGA-S95", true}},
    {"vega-s95-pro", {"VEGA-S95", true}},
    {"vega-s95-telos", {"VEGA-S95", true}},
    {"vega-s96", {"P230-Q200", true}},

    // Ugoos
    {"am6", {"UGOOS-AM6", true}},

    // Videostrong
    {"gxl-kii-pro", {"P230-Q200", true}},
    {"gxm-kiii-pro", {"P230-Q200", true}},
    {"kii-pro", {"KII-PRO", true}},

    // Wetek
    {"core2", {"P230-Q200", true}},
    {"hub", {"WETEK-HUB", true}},
    {"play2", {"WETEK-PLAY2", true}},

    // clang-format on
};

static const std::array<std::string_view, 26> kSupportedVendors = {
    "amediatech,",
    "azw,",
    "bananapi,",
    "cyx,",
    "dream,",
    "freebox,",
    "friendlyarm,",
    "haochuangyi,",
    "hardkernel,",
    "khadas,",
    "kingnovel,",
    "libretech,",
    "minix,",
    "mntre,",
    "nexbox,",
    "oranth,",
    "osmc,",
    "phicomm,",
    "radxa,",
    "seirobotics,",
    "smartlabs,",
    "tronsmart,",
    "ugoos,",
    "videostrong,",
    "wetek,",
    "amlogic," // Intentional to prevent false association
};

static std::string GetNormalizedSoundCard(std::string s) {
    s.erase(std::remove(s.begin(), s.end(), '-'), s.end());
    return s;
}

std::vector<std::string> ReadDtCompatible(const std::string& filename) {
    std::vector<std::string> result;
    std::ifstream file(filename, std::ios::binary);

    if (!file) {
        std::cerr << "Could not open file: " << filename << std::endl;
        return result;
    }

    std::string buffer;
    char ch;

    // Read file byte by byte
    while (file.get(ch)) {
        if (ch != '\0') {
            buffer += ch;
        } else {
            if (!buffer.empty()) {
                result.push_back(buffer);
                buffer.clear();
            }
        }
    }

    // Push any remaining buffer as a string
    if (!buffer.empty()) {
        result.push_back(buffer);
    }

    return result;
}

int main() {
    bool ret = true;

    std::vector<std::string> compatibles = ReadDtCompatible(kDtCompatiblePath);
    if (compatibles.empty()) {
        return EXIT_FAILURE;
    }

    std::string device;
    for (const auto& compatible : compatibles) {
        if (!device.empty()) continue;
        const bool matches_vendor =
            std::any_of(kSupportedVendors.begin(), kSupportedVendors.end(),
                        [&](std::string_view v) {
                            return StartsWith(compatible, v);
                        });
        if (!matches_vendor) continue;
        device = compatible.substr(compatible.find(',') + 1);
    }

    if (device.empty()) {
        return EXIT_FAILURE;
    }

    auto it = kDeviceInfoMap.find(device);
    if (it != kDeviceInfoMap.end()) {
        if (!it->second.sound_card_model.empty()) {
            SetProperty("ro.vendor.audio.primary.card_name",
                        GetNormalizedSoundCard(it->second.sound_card_model));
        }

        if (!it->second.bluetooth) {
            SetProperty("config.disable_bluetooth", "true");
        }
    }

    return ret ? EXIT_SUCCESS : EXIT_FAILURE;
}
