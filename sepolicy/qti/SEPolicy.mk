#
# Copyright (C) 2022-2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

OPLUS_QTI_SEPOLICY_PATH := $(patsubst %/,%,$(dir $(lastword $(MAKEFILE_LIST))))

SEPOLICY_PLATFORM := $(subst device/qcom/sepolicy_vndr/,,$(SEPOLICY_PATH))

BOARD_VENDOR_SEPOLICY_DIRS += \
    $(OPLUS_QTI_SEPOLICY_PATH)/vendor \
    $(OPLUS_QTI_SEPOLICY_PATH)/vendor/$(SEPOLICY_PLATFORM)

SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
    $(OPLUS_QTI_SEPOLICY_PATH)/private \
    $(OPLUS_QTI_SEPOLICY_PATH)/private/$(SEPOLICY_PLATFORM)

SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += \
    $(OPLUS_QTI_SEPOLICY_PATH)/public \
    $(OPLUS_QTI_SEPOLICY_PATH)/public/$(SEPOLICY_PLATFORM)

ifneq ($(SEPOLICY_PLATFORM), legacy-um)
BOARD_VENDOR_SEPOLICY_DIRS += \
    $(OPLUS_QTI_SEPOLICY_PATH)/vendor/common-um

SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
    $(OPLUS_QTI_SEPOLICY_PATH)/private/common-um

SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += \
    $(OPLUS_QTI_SEPOLICY_PATH)/public/common-um
endif

include device/lineage/sepolicy/libperfmgr/sepolicy.mk
