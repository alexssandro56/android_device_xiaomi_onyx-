#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-FileCopyrightText: The ATHENA Project
# SPDX-License-Identifier: Apache-2.0
#

# ATHENA flags (set before vendor/athena reads them)
ATHENA_MAINTAINER := alexssandro56
ATHENA_BUILD_TYPE ?= UNOFFICIAL
# After the framework ports are merged (AthenaOs-onyx/android_frameworks_base PRs):
# ATHENA_INCLUDE_WEATHER := true      # PR #3
# ATHENA_INCLUDE_OPTIMIZER := true    # PR #3
# ATHENA_INCLUDE_INFINITY := true
# TARGET_INCLUDE_PENTAS := true

# Device setup comes from the Lineage product.
$(call inherit-product, device/xiaomi/onyx/lineage_onyx.mk)

# ATHENA
$(call inherit-product, vendor/athena/config/common.mk)

# Bypass charging tile (packages/apps/BypassCharging, AthenaOs-onyx)
PRODUCT_PACKAGES += \
    BypassCharging

PRODUCT_NAME := athena_onyx
