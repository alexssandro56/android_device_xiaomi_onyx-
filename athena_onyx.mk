#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-FileCopyrightText: The ATHENA Project
# SPDX-License-Identifier: Apache-2.0
#

# ATHENA flags (set before vendor/athena reads them)
ATHENA_MAINTAINER := alexssandro56
ATHENA_BUILD_TYPE ?= UNOFFICIAL
# TARGET_INCLUDE_PENTAS := true    # after the Pentas port, see athena_manifest

# Device setup comes from the Lineage product.
$(call inherit-product, device/xiaomi/onyx/lineage_onyx.mk)

# ATHENA
$(call inherit-product, vendor/athena/config/common.mk)

PRODUCT_NAME := athena_onyx
