# SPDX-License-Identifier: Apache-2.0

_n5120_vendor_compat_local_path := $(LOCAL_PATH)
LOCAL_PATH := vendor/samsung/n5120
include vendor/samsung/n5120/n5120-vendor-blobs.mk

# Only the generated Samsung RIL may install at vendor/lib/libsec-ril.so.
PRODUCT_COPY_FILES := $(filter-out %:vendor/lib/libsec-ril.so,$(PRODUCT_COPY_FILES))

LOCAL_PATH := $(_n5120_vendor_compat_local_path)
_n5120_vendor_compat_local_path :=

PRODUCT_PACKAGES += exynos_qcom_libsec_ril_compat smdk4412_libcutils_compat
