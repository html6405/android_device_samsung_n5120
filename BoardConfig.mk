#
# Copyright (C) 2013 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# This variable is set first, so it can be overridden
# by BoardConfigVendor.mk

-include device/samsung/kona-common/BoardConfigCommon.mk
-include device/samsung/smdk4412-qcom-common/BoardCommonConfig.mk

# First-stage init mounts RADIO after switching to the read-only system root.
BOARD_ROOT_EXTRA_FOLDERS += firmware

# QCKS stages modem files on a dedicated partition on this model.
BOARD_ROOT_EXTRA_SYMLINKS := $(filter-out /data/tombstones:/tombstones,$(BOARD_ROOT_EXTRA_SYMLINKS))
BOARD_ROOT_EXTRA_FOLDERS += tombstones

LOCAL_PATH := device/samsung/n5120

TARGET_SPECIFIC_HEADER_PATH += $(LOCAL_PATH)/include

# RIL
BOARD_PROVIDES_LIBRIL := true
BOARD_MODEM_TYPE := mdm9x35

# Kernel
TARGET_KERNEL_CONFIG := lineageos_n5120_defconfig
BOARD_KERNEL_CMDLINE := $(filter-out console=%,$(BOARD_KERNEL_CMDLINE)) console=null

# Filesystem
BOARD_BOOTIMAGE_PARTITION_SIZE := 8388608
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 1610612736
BOARD_USERDATAIMAGE_PARTITION_SIZE := 11811160048
BOARD_FLASH_BLOCK_SIZE := 2048
TARGET_USERIMAGES_USE_EXT4 := true

# Recovery
TARGET_RECOVERY_FSTAB := device/samsung/n5120/rootdir/fstab.smdk4x12
TARGET_RECOVERY_DENSITY := mdpi
TARGET_USERIMAGES_USE_F2FS := true
RECOVERY_FSTAB_VERSION := 2

# Selinux
# Shared Qualcomm service rules replace the identical local LTE copies.
BOARD_VENDOR_SEPOLICY_DIRS += device/samsung/smdk4412-qcom-common/selinux/vendor
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += device/samsung/smdk4412-qcom-common/selinux/private
BOARD_VENDOR_SEPOLICY_DIRS += device/samsung/n5120/selinux/vendor
SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += device/samsung/n5120/selinux/public
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += device/samsung/n5120/selinux/private

# assert
TARGET_OTA_ASSERT_DEVICE := GT-N5120,n5120,konalte,konaltexx

# QCOM BoardCommonConfig is included after Kona; retain the safe block OTA hooks.
TARGET_RELEASETOOLS_EXTENSIONS := device/samsung/kona-common/releasetools

# Requires the matching shared file_contexts guard extension before building.
# Retain this model's existing partition labels; never apply the N80xx numbering.
BOARD_SEPOLICY_M4DEFS += target_exynos4_partition_layout=n5120
