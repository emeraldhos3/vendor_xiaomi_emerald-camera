#
# SPDX-License-Identifier: Apache-2.0
#
# Pluggable Xiaomi Camera 6.8.002090.2 port (6.8-0.11-emerald-r6).
# Include BEFORE vendor/xiaomi/emerald/emerald-vendor.mk so the EIS overrides
# take precedence via PRODUCT_COPY_FILES first-one-wins semantics.
#

CAMERA_PORT_68_PATH := vendor/xiaomi/emerald-camera

PRODUCT_SOONG_NAMESPACES += \
    $(CAMERA_PORT_68_PATH)

PRODUCT_PACKAGES += \
    XiaomiCamera \
    MiuiCameraIconOverlay

# Permissions, default grants, and hidden API allowlist
PRODUCT_COPY_FILES += \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/etc/default-permissions/default-permissions-emerald-xiaomi-camera.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/default-permissions/default-permissions-emerald-xiaomi-camera.xml \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/etc/permissions/privapp-permissions-emerald-xiaomi-camera.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-emerald-xiaomi-camera.xml \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/etc/sysconfig/miuicamera68-hiddenapi-package-allowlist.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/sysconfig/miuicamera68-hiddenapi-package-allowlist.xml

# EIS configs overridden by the 6.8 port (first-one-wins over emerald-vendor.mk)
PRODUCT_COPY_FILES += \
    $(CAMERA_PORT_68_PATH)/prebuilt/vendor/etc/camera/eis/N6_200M_S3.bin:$(TARGET_COPY_OUT_VENDOR)/etc/camera/eis/N6_200M_S3.bin \
    $(CAMERA_PORT_68_PATH)/prebuilt/vendor/etc/camera/eis/N6_64M.bin:$(TARGET_COPY_OUT_VENDOR)/etc/camera/eis/N6_64M.bin

# MTK Android 17 JNI bridges bundled alongside XiaomiCamera.apk
PRODUCT_COPY_FILES += \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/lib/arm64/android.hardware.graphics.common-V6-ndk.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/lib/arm64/android.hardware.graphics.common-V6-ndk.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/lib/arm64/libcamera_algoup_jni.xiaomi.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/lib/arm64/libcamera_algoup_jni.xiaomi.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/lib/arm64/libcamera_ispinterface_jni.xiaomi.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/lib/arm64/libcamera_ispinterface_jni.xiaomi.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/lib/arm64/libhidltransport.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/lib/arm64/libhidltransport.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/lib/arm64/libmtkisp_metadata_sys.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/lib/arm64/libmtkisp_metadata_sys.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/lib/arm64/vendor.mediatek.hardware.camera.isphal-V1-ndk.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/lib/arm64/vendor.mediatek.hardware.camera.isphal-V1-ndk.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/lib/arm64/vendor.mediatek.hardware.camera.isphal@1.0.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/lib/arm64/vendor.mediatek.hardware.camera.isphal@1.0.so

# Leica Essential dex extensions, assets, and native libraries
PRODUCT_COPY_FILES += \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/classes11.dex:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/classes11.dex \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/classes12.dex:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/classes12.dex \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/legend18/leica_filter_param_m10r_snapshot.bin:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/legend18/leica_filter_param_m10r_snapshot.bin \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/legend18/leica_filter_param_m3.bin:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/legend18/leica_filter_param_m3.bin \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/legend18/leica_filter_param_m9_snapshot.bin:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/legend18/leica_filter_param_m9_snapshot.bin \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/legend18/provenance.json:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/legend18/provenance.json \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/leica_filter_param_m3.bin:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/leica_filter_param_m3.bin \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/leica_filter_param_m9_preview.bin:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/leica_filter_param_m9_preview.bin \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/leica_filter_param_m9_snapshot.bin:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/leica_filter_param_m9_snapshot.bin \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/leica-v43-ui/camera_M3.webp:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/leica-v43-ui/camera_M3.webp \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/leica-v43-ui/camera_M9.webp:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/leica-v43-ui/camera_M9.webp \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/leica-v43-ui/provenance.json:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/leica-v43-ui/provenance.json \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/leica-v43-ui/sample_M3.webp:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/leica-v43-ui/sample_M3.webp \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/leica-v43-ui/sample_M9.webp:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/leica-v43-ui/sample_M9.webp \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/leica-v4/dsp/libQnnHtpV81.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/leica-v4/dsp/libQnnHtpV81.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/leica-v4/dsp/libQnnHtpV81Skel.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/leica-v4/dsp/libQnnHtpV81Skel.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/leica-v4/human_segmentation_768/lm_human_segmentation_768_model:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/leica-v4/human_segmentation_768/lm_human_segmentation_768_model \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/leica-v4/human_segmentation_768/lm_human_segmentation_768_pipeline:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/leica-v4/human_segmentation_768/lm_human_segmentation_768_pipeline \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/leica-v4/styletrans_colorfix.minn:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/leica-v4/styletrans_colorfix.minn \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/leica-v4/styletrans_high.minn:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/leica-v4/styletrans_high.minn \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/leica-v4/styletrans_low.minn:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/leica-v4/styletrans_low.minn \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/assets/leica-v4/styletrans_params.json:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/assets/leica-v4/styletrans_params.json \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/lib/libLMSceneSeg.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/lib/libLMSceneSeg.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/lib/libQnnHtp.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/lib/libQnnHtp.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/lib/libQnnHtpV81Stub.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/lib/libQnnHtpV81Stub.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/lib/libQnnSystem.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/lib/libQnnSystem.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/lib/libb43tone.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/lib/libb43tone.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/lib/libleicacxx_s.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/lib/libleicacxx_s.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/lib/libleicamodelembed.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/lib/libleicamodelembed.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/lib/libleicaquality.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/lib/libleicaquality.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/lib/libm9b2.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/lib/libm9b2.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/lib/libm9base.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/lib/libm9base.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/lib/libmadridlegend.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/lib/libmadridlegend.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/lib/libmialgo_monopan.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/lib/libmialgo_monopan.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/lib/libmialgo_styletrans.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/lib/libmialgo_styletrans.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/lib/libmialgo_utils.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/lib/libmialgo_utils.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/lib/libmonopan_runner.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/lib/libmonopan_runner.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/lib/libperson_runner.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/lib/libperson_runner.so \
    $(CAMERA_PORT_68_PATH)/prebuilt/system/priv-app/XiaomiCamera/leica/lib/libstyletrans_runner.so:$(TARGET_COPY_OUT_SYSTEM)/priv-app/XiaomiCamera/leica/lib/libstyletrans_runner.so
