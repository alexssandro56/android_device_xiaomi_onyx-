#
# SPDX-FileCopyrightText: The OuroborOS Project
# SPDX-License-Identifier: Apache-2.0
#
# Inherited by device/<vendor>/<device>/ouroboros_<device>.mk after the
# LineageOS product. vendor/lineage stays the build base; everything below is
# OuroborOS's own.

OURO_VENDOR := vendor/ouroboros

$(call inherit-product, $(OURO_VENDOR)/config/version.mk)

# Overlays (framework defaults)
PRODUCT_PACKAGE_OVERLAYS += $(OURO_VENDOR)/overlay/common

# OuroborOS apps
PRODUCT_PACKAGES += \
    OuroCenter

# Optional: Pentas (Yasvara). Needs Yasvara's frameworks/base changes (Nada),
# so it is off unless the tree carries them.
ifeq ($(TARGET_INCLUDE_PENTAS),true)
PRODUCT_PACKAGES += Pentas
endif
