#
# Copyright (C) 2022 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/twrp_X6833B.mk

COMMON_LUNCH_CHOICES := \
    twrp_X6833B-user \
    twrp_X6833B-userdebug \
    twrp_X6833B-eng
LOCAL_PATH := \$(call my-dir)

PRODUCT_MAKEFILES := \
    \$(LOCAL_DIR)/twrp_X6833B.mk

COMMON_LUNCH_CHOICES := \
    twrp_X6833B-ap2a-eng
