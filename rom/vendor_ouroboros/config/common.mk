#
# SPDX-FileCopyrightText: The OuroborOS Project
# SPDX-License-Identifier: Apache-2.0
#
# Inherited by device/<vendor>/<device>/ouroboros_<device>.mk after the
# Lineage product. vendor/lineage (ZeroOne fork) stays the build base;
# this file only adds OuroborOS on top of it.

OURO_VENDOR := vendor/ouroboros

$(call inherit-product, $(OURO_VENDOR)/config/version.mk)

# Overlays (branding strings, default settings)
PRODUCT_PACKAGE_OVERLAYS += $(OURO_VENDOR)/overlay/common

# ---------------------------------------------------------------------------
# Pentas (Yasvara game sidebar) and what it needs.
# The device must also include packages/apps/Pentas/sepolicy/sepolicy.mk.
# ---------------------------------------------------------------------------
ifeq ($(TARGET_INCLUDE_PENTAS),true)
PRODUCT_PACKAGES += \
    Pentas \
    pantaud \
    pantau_atlas
endif

# ---------------------------------------------------------------------------
# Infinity X features (stage 2: enable once the framework patches are in)
# ---------------------------------------------------------------------------
ifeq ($(OURO_INCLUDE_INFINITY_APPS),true)
PRODUCT_PACKAGES += \
    OmniJaws \
    OmniStyle \
    AxQuickLook
endif
