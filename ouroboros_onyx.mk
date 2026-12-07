#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-FileCopyrightText: The OuroborOS Project
# SPDX-License-Identifier: Apache-2.0
#

# OuroborOS = ZeroOne OS (LineageOS 24) + features from Infinity X + Pentas.
# The Lineage product keeps all the device setup; OuroborOS only adds on top.

# OuroborOS build flags (set before the inherits below read them)
OURO_MAINTAINER := alexssandro56
OURO_BUILD_TYPE ?= UNOFFICIAL
TARGET_INCLUDE_PENTAS := true

$(call inherit-product, device/xiaomi/onyx/lineage_onyx.mk)

# OuroborOS branding, packages and version.
$(call inherit-product, vendor/ouroboros/config/common.mk)

PRODUCT_NAME := ouroboros_onyx
