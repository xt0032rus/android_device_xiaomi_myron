# Myron changelog

[English](CHANGELOG.md) · [Русский](CHANGELOG.ru.md)

## 2026-12-01 — Development summary

Project Infinity-X for Redmi K90 Pro Max / POCO F8 Ultra (`myron`).
This is a cumulative summary of the current device, vendor, kernel and hardware
commits. Reverted experiments are excluded. It is not a declaration that every
feature has been validated in a released build.

### Highlights

- Updated the stock device/vendor base to HyperOS **OS4.0.8.0.XPMCNXM**.
- Updated the source-built GKI kernel to **Linux 6.12.118** with Kleaf integration.
- Integrated **KernelSU Next 3.4.2** and **SUSFS 2.3.0**.
- Fixed eSIM type switching through RadioConfig and updated EuiccGoogle.
- Fixed the MiuiCamera crash when taking photos with the volume buttons; confirmed on the device.
- Fixed VPP startup and its read-only FastRPC session access while keeping SELinux **Enforcing**.

### Camera

- Replaced the unavailable `MiuiSettings.System` call in MiuiCamera with the AOSP Settings API.
- Fixed 4K/8K video saving and supplied missing camera DSP runtime libraries.
- Added MiSys AIDL declarations and corrected the camera pushservice domain.
- Fixed native-window symbol version compatibility in the pendant wrapper.
- Allowed the camera HAL to read its cgroup placement.

### Fingerprint, sensors and recovery

- Added the framework UDFPS long-press sensor and the screen-off fingerprint unlock setting, disabled by default.
- Disabled the legacy background fingerprint scanner on devices using the framework gesture path to avoid duplicate scans.
- Added an AIDL AOD notifier that enables the Xiaomi AOD sensor while dozing.
- Included the FocalTech driver, `xiaomi_touch`/`qts` dependencies, firmware and touch-processing libraries in recovery.

### Audio, Bluetooth and display

- Fixed conflicting AAC/A2DP routing that could leave media playing through the phone speaker.
- Integrated Nahida LunarisDolby and restored the required DAP/DMS components and VINTF declarations.
- Restored I/O-handle updates for tunneled AIDL audio effects.
- Kept the WFD HDCP service alive after clients disconnect to avoid its problematic teardown.
- Relocated optional Dolby Vision tuning overrides from shared storage to `/vendor/etc/dv`.

### Kernel and Wi-Fi

- Fixed IPA packet ownership, reinjection queue cleanup and partial-initialization error handling.
- Fixed CNSS suspend rollback when saving PCI state fails.
- Adapted the Wi-Fi monitor callback to the cfg80211 interface.
- Added MCA thermal-level validation and synchronized panel notifier removal with active callbacks.
- Added MiTEE log-reader recovery after ring-buffer overflow.
- Adapted the Xiaomi UFS BSG queue setup to the updated kernel API.

### SELinux and boot configuration

- Added exact contexts for legacy radio, sensor and display configuration properties instead of granting access to generic property areas.
- Fixed audio HAL access to MiEvent and SystemUI access to the USB webcam capability property.
- Added dedicated labels and scoped access for remoteproc coredump controls and the UFS discard limit.
- Removed invalid permission changes on the `modem_diag` symlink.
- Moved legacy radio restart actions to system_ext init without expanding vendor_init access to platform radio properties.
- Updated USB gadget composition tables and Kleaf manifest/configuration dependencies.

### Validation and remaining work

- Source-built Linux 6.12.118 boot, eSIM, fingerprint enrollment, Bluetooth media routing and the camera volume-button fix have been exercised on the device during development.
- VPP startup was checked with SELinux Enforcing. Wi-Fi traffic and IPA initialization were checked without a new driver crash in the observed test window.
- The latest sensor/composer property contexts, Dolby Vision override paths, radio init relocation and boot sysfs labels still need verification after rebuilding and flashing them.
- Recovery touch and AOD brightness behavior still need complete hands-on validation.
- Some SELinux denials remain. Complete removal of all denials and long-term stability have not been established.
