#
# Copyright (C) 2023-2025 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from the proprietary version
include vendor/xiaomi/miuicamera-gauguin/BoardConfigVendor.mk

MIUICAMERA_PATH := device/xiaomi/miuicamera-gauguin

# Properties
TARGET_SYSTEM_PROP += $(MIUICAMERA_PATH)/system.prop

# Sepolicy MiSys
BOARD_VENDOR_SEPOLICY_DIRS += \
    $(MIUICAMERA_PATH)/sepolicy/misys/vendor

SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
    $(MIUICAMERA_PATH)/sepolicy/misys/private

SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += \
    $(MIUICAMERA_PATH)/sepolicy/misys/public

# Sepolicy Camera
BOARD_VENDOR_SEPOLICY_DIRS += \
    $(MIUICAMERA_PATH)/sepolicy/vendor

SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
    $(MIUICAMERA_PATH)/sepolicy/private

SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += \
    $(MIUICAMERA_PATH)/sepolicy/public

# VINTF
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += \
    $(MIUICAMERA_PATH)/configs/vintf/framework_compatibility_matrix.xml
