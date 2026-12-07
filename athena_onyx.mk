#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-FileCopyrightText: The ATHENA Project
# SPDX-License-Identifier: Apache-2.0
#

# ATHENA flags (set before vendor/athena reads them)
ATHENA_MAINTAINER := alexssandro56
ATHENA_BUILD_TYPE ?= UNOFFICIAL
# After the ports (see athena_manifest README):
# ATHENA_INCLUDE_INFINITY := true
# TARGET_INCLUDE_PENTAS := true

# Device setup comes from the Lineage product.
$(call inherit-product, device/xiaomi/onyx/lineage_onyx.mk)

# ATHENA
$(call inherit-product, vendor/athena/config/common.mk)

PRODUCT_NAME := athena_onyx
