ifneq ($(AUDIO_USE_STUB_HAL), true)
ifeq ($(TARGET_USES_QCOM_MM_AUDIO), true)

MY_LOCAL_PATH := $(call my-dir)

include $(MY_LOCAL_PATH)/hal/Android.mk
include $(MY_LOCAL_PATH)/hal/audio_extn/Android.mk
include $(MY_LOCAL_PATH)/audio-effects/Android.mk
# Source AGM client + parser only. Core AGM/AGMIPC remain Xiaomi prebuilts.
include $(CLEAR_VARS)
LOCAL_MODULE := libagm_headers
LOCAL_VENDOR_MODULE := true
LOCAL_EXPORT_C_INCLUDE_DIRS := $(MY_LOCAL_PATH)/agm/service/inc/public
include $(BUILD_HEADER_LIBRARY)

include $(MY_LOCAL_PATH)/agm/ipc/HwBinders/agm_ipc_client/Android.mk
include $(MY_LOCAL_PATH)/agm/snd_parser/Android.mk

# libarosal_headers normally comes from a separate CAF repo not in our manifest.
include $(CLEAR_VARS)
LOCAL_MODULE := libarosal_headers
LOCAL_VENDOR_MODULE := true
LOCAL_EXPORT_C_INCLUDE_DIRS := $(MY_LOCAL_PATH)/agm/service/inc/public
include $(BUILD_HEADER_LIBRARY)

include $(MY_LOCAL_PATH)/agm/plugins/tinyalsa/Android.mk

endif
endif
