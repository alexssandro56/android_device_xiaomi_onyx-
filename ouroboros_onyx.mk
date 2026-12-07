#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-FileCopyrightText: The OuroborOS Project
# SPDX-License-Identifier: Apache-2.0
#

# OuroborOS: pure LineageOS 24 plus OuroborOS's own vendor and apps.
# The Lineage product keeps all the device setup; OuroborOS only adds on top.

# OuroborOS build flags (set before the inherits below read them)
OURO_MAINTAINER := alexssandro56
OURO_BUILD_TYPE ?= UNOFFICIAL

$(call inherit-product, device/xiaomi/onyx/lineage_onyx.mk)

# OuroborOS branding, apps and version.
$(call inherit-product, vendor/ouroboros/config/common.mk)

PRODUCT_NAME := ouroboros_onyx
