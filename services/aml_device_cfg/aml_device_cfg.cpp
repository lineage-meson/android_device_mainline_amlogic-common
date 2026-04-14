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
} device_info_t;

const std::unordered_map<std::string, device_info_t> kDeviceInfoMap = {
    // clang-format off

    // Amediatech
    {"x96-air", {"X96-AIR"}},
    {"x96-air-gbit", {"X96-AIR"}},
    {"x96-max", {"X96-MAX"}},

    // Amlogic
    {"p200", {"P200"}},
    {"p201", {"P201"}},
    {"p212", {"S905X-P212"}},
    {"p230", {"P230-Q200"}},
    {"p231", {"P230-Q200"}},
    {"p241", {"GXL-P241"}},
    {"p271", {"P271"}},
    {"p281", {"P230-Q200"}},
    {"q200", {"P230-Q200"}},
    {"q201", {"P230-Q200"}},
    {"s400", {"AXG-S400"}},
    {"u200", {"U200"}},

    // Azw
    {"gsking-x", {"GSKING-X"}},
    {"gt1-ultimate", {"P230-Q200"}},
    {"gtking", {"GTKING-PRO"}},

    // Bananapi
    {"bpi-cm4", {"MNT-REFORM2-BPI-CM4"}},
    {"bpi-cm4io", {"BPI-CM4IO"}},
    {"bpi-m2-pro", {"BPI-M2-PRO"}},
    {"bpi-m2s", {"BPI-M2S"}},
    {"bpi-m5", {"BPI-M5"}},

    // Cyx
    {"a95xf3-air", {"A95XF3-AIR"}},
    {"a95xf3-air-gbit", {"A95XF3-AIR"}},

    // Dream
    {"dreambox-one", {"DREAMBOX"}},
    {"dreambox-two", {"DREAMBOX"}},

    // Freebox
    {"fbx8am", {"fbx8am"}},

    // Friendlyarm
    {"nanopi-k2", {"NANOPI-K2"}},

    // Haochuangyi
    {"h96-max", {"H96-MAX"}},

    // Hardkernel
    {"odroid-c2", {"ODROID-C2"}},
    {"odroid-c4", {"ODROID-C4"}},
    {"odroid-go-ultra", {"Odroid GO Ultra"}},
    {"odroid-hc4", {"ODROID-HC4"}},
    {"odroid-n2", {"ODROID-N2"}},
    {"odroid-n2-plus", {"ODROID-N2"}},
    {"odroid-n2l", {"ODROID-N2L"}},

    // Khadas
    {"vim", {"KHADAS-VIM"}},
    {"vim2", {"KHADAS-VIM2"}},
    {"vim3", {"KHADAS-VIM3"}},
    {"vim3l", {"G12B-KHADAS-VIM3L"}},

    // Kingnovel
    {"r-box-pro", {"RBOX-PRO"}},

    // Libretech
    {"aml-a311d-cc", {"LC-ALTA"}},
    {"aml-s805x-ac", {"LIBRETECH-AC"}},
    {"aml-s905d-pc", {"LIBRETECH-PC"}},
    {"aml-s905d3-cc", {"LC-SOLITUDE"}},
    {"aml-s905x-cc", {"LIBRETECH-CC"}},
    {"aml-s905x-cc-v2", {"LIBRETECH-CC-V2"}},
    {"aml-s912-pc", {"LIBRETECH-PC"}},

    // Minix
    {"neo-u9h", {"P230-Q200"}},

    // Mntre
    {"reform2-cm4", {"MNT-REFORM2-BPI-CM4"}},

    // Nexbox
    {"a1", {"NEXBOX-A1"}},
    {"a95x", {"NEXBOX-A95X"}},

    // Oranth
    {"tx3-mini", {"P230-Q200"}},

    // Osmc
    {"vero4k", {"VERO4K"}},
    {"vero4k-plus", {"P230-Q200"}},

    // Phicomm
    {"n1", {"P230-Q200"}},

    // Radxa
    {"zero", {"RADXA-ZERO"}},
    {"zero2", {"RADXA-ZERO2"}},

    // Seirobotics
    {"sei510", {"SEI510"}},
    {"sei610", {"SEI610"}},

    // Smartlabs
    {"sml5442tw", {"P230-Q200"}},

    // Tronsmart
    {"vega-s95", {"VEGA-S95"}},
    {"vega-s95-meta", {"VEGA-S95"}},
    {"vega-s95-pro", {"VEGA-S95"}},
    {"vega-s95-telos", {"VEGA-S95"}},
    {"vega-s96", {"P230-Q200"}},

    // Ugoos
    {"am6", {"UGOOS-AM6"}},

    // Videostrong
    {"gxl-kii-pro", {"P230-Q200"}},
    {"gxm-kiii-pro", {"P230-Q200"}},
    {"kii-pro", {"KII-PRO"}},

    // Wetek
    {"core2", {"P230-Q200"}},
    {"hub", {"WETEK-HUB"}},
    {"play2", {"WETEK-PLAY2"}},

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
    }

    return ret ? EXIT_SUCCESS : EXIT_FAILURE;
}
