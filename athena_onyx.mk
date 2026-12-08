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
# LockStyles (Lunaris): after frameworks/base has it and snippets/athena-lockstyles.xml is synced
# ATHENA_INCLUDE_LOCKSTYLES := true
# Pentas (ShadeDark): GameSpace merged (AthenaOs-onyx/android_frameworks_base#4)
TARGET_INCLUDE_PENTAS := true

# Device setup comes from the Lineage product.
$(call inherit-product, device/xiaomi/onyx/lineage_onyx.mk)

# ATHENA
$(call inherit-product, vendor/athena/config/common.mk)

# Bypass charging tile (packages/apps/BypassCharging, AthenaOs-onyx)
PRODUCT_PACKAGES += \
    BypassCharging

PRODUCT_NAME := athena_onyx
