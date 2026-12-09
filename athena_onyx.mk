#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-FileCopyrightText: The ATHENA Project
# SPDX-License-Identifier: Apache-2.0
#

# ATHENA flags (set before vendor/athena reads them)
ATHENA_MAINTAINER := alexssandro56
ATHENA_BUILD_TYPE ?= UNOFFICIAL
# Weather and optimizer: frameworks/base changes merged (AthenaOs-onyx/android_frameworks_base#3)
ATHENA_INCLUDE_WEATHER := true
ATHENA_INCLUDE_OPTIMIZER := true
ATHENA_INCLUDE_QUICKLOOK := true
# ATHENA_INCLUDE_INFINITY := true
# LockStyles (Lunaris): merged (AthenaOs-onyx/android_frameworks_base#1)
ATHENA_INCLUDE_LOCKSTYLES := true
# Pentas (ShadeDark): GameSpace merged (AthenaOs-onyx/android_frameworks_base#4)
TARGET_INCLUDE_PENTAS := true
# From Lunaris: call recording, on-device log reader, Bluetooth headset settings
ATHENA_INCLUDE_BCR := true
ATHENA_INCLUDE_MATLOG := true
ATHENA_INCLUDE_BTHELPER := true

# ATHENA's name in place of ZeroOne's. Listed here, before anything is inherited, so it
# wins over vendor/lineage's overlay that names ZeroOne (vendor/athena/config/common.mk).
PRODUCT_PACKAGE_OVERLAYS += vendor/athena/overlay/branding
# No ZeroOne Hub boot animation styles: they carry ZeroOne's logo. ATHENA's animation
# replaces the default one.
ZEROONE_BOOTANIMATION_STYLES :=

# Device setup comes from the Lineage product.
$(call inherit-product, device/xiaomi/onyx/lineage_onyx.mk)

# ATHENA
$(call inherit-product, vendor/athena/config/common.mk)

# Bypass charging tile (packages/apps/BypassCharging, AthenaOs-onyx)
PRODUCT_PACKAGES += \
    BypassCharging

PRODUCT_NAME := athena_onyx
