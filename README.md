# Xiaomi Camera 6.8.002090.2 (Pluggable Module)

Ported from Magisk/KernelSU module `emerald_xiaomi_camera_port` (`6.8-0.11-emerald-r6`, `versionCode=6811`).

## Enable / Disable with One Line

In `device/xiaomi/emerald/device.mk`:

```makefile
TARGET_ENABLE_XIAOMI_CAMERA_68 ?= true
```

Set to `false` (or override in your product makefile / build environment) to completely exclude the APK, Leica assets/libs/dex, icon overlay, XML permissions/hiddenapi allowlist, EIS overrides, and SELinux rules.

## What Was Ported

- `prebuilt/system/priv-app/XiaomiCamera/XiaomiCamera.apk` (`presigned`, `preprocessed`, `privileged`, `dex_preopt: false`, `overrides: Aperture/Camera2/Snap`)
- `prebuilt/system/priv-app/XiaomiCamera/leica/` (dex extensions, assets, native libs)
- `prebuilt/system/priv-app/XiaomiCamera/lib/arm64/` (MTK Android 17 JNI bridges)
- `prebuilt/product/overlay/MiuiCameraIconOverlay/MiuiCameraIconOverlay.apk` (`.idsig` omitted)
- `prebuilt/system/etc/{default-permissions,permissions,sysconfig}/` XML files
- `prebuilt/vendor/etc/camera/eis/{N6_200M_S3,N6_64M}.bin` (override stock vendor copies via `PRODUCT_COPY_FILES` first-one-wins ordering)
- `sepolicy/vendor/file_contexts`: labels `/vendor/lib64/libwa_cap_refocus.so` as `same_process_hal_file` (replaces the `post-fs-data.sh` bind-mount relabel)
- `sepolicy/vendor/xiaomi_camera_port.te`: rules from `sepolicy.rule` (`priv_app` / `priv_app_36` ↔ `mtk_hal_camera`, `hal_misys_vendor_default`, `camera_vendor_data_file`)

## Note on Magisk Runtime Scripts

- `post-fs-data.sh`: replaced by build-time SELinux labeling (`file_contexts`) and file permissions.
- `service.sh` / `grant-permissions.sh`: runtime permissions are handled by `default-permissions-emerald-xiaomi-camera.xml`. The two appops (`MANAGE_EXTERNAL_STORAGE` and `WRITE_SETTINGS`) are **not** automatically set by `default-permissions.xml` for non-platform-signed apps; if needed on a fresh flash, grant them in app settings or via `cmd appops set com.android.camera MANAGE_EXTERNAL_STORAGE allow` / `WRITE_SETTINGS allow`.
