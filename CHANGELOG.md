# Myron changelog

[English](CHANGELOG.md) · [Русский](CHANGELOG.ru.md)

## 2026-12-05 — Bluetooth restoration, wireless charging and translations

### Bluetooth

- Restored the Myron primary audio routes from lolipuru `lineage-24.0`, including hardware A2DP codec encodings and SCO call routes (`myron`: `5e388c5`).
- Restored upstream Bluetooth properties, advanced transport, XPAN defaults and `nv_mac` groups. Removed local property overrides, the unused common primary audio configuration and custom Bluetooth MAC/offload SELinux rules (`sm8850-common`: `4716b17`).
- Bluetooth kernel drivers and DT already match the selected upstream references. Stock OS4.0.8 audio libraries and firmware were retained; this does not reproduce an older proprietary firmware stack.

### Codec2 and wireless charging

- Declared Codec2 AIDL V2 in the vendor manifest and added an idempotent extraction fixup matching the stock service dependency (`device sm8850-common`: `9bcd387`; `vendor sm8850-common`: `34ff5fc`).
- Updated SC96281 initialization for Myron's default pinctrl and separate Hall inputs. Fixed RX interrupt flag collection, probe error propagation, IRQ/work initialization and managed cleanup (`sm8850`: `772dc6bc609e`).
- Changed the MCA wireless interrupt queue to process events in arrival order (`sm8850`: `9ecffb93f728`).

### LunarisDolby

- Completed coverage of 333 interface strings across 21 languages, localized profile overlays, added app language selection and enabled RTL layout (`vendor/lunaris/dolby`: `5a3476e`).
- Preserved existing English/Russian resources and manual translations. New machine-assisted translations require native-speaker review.

### Validation

- Bluetooth property and XML comparisons, route reference checks and host SELinux policy/context checks passed. Policy checks used adjusted existing expanded build input.
- Codec2 extraction tests and an isolated VINTF compatibility check passed. SC96281/FIFO host tests passed with ASan/UBSan; kernel checkpatch reported no errors or warnings.
- Localization coverage, format checks, AAPT2 resource compilation and resource-only linking passed. Working-tree whitespace checks passed.
- No ROM/kernel build or installation was performed for this update. Bluetooth music, incoming calls, bidirectional call audio and wireless charging require device testing after rebuilding. Saved persistent properties may override new ROM defaults.

## 2026-12-04 — Bluetooth, kernel hardening and audio settings

These changes are committed in the development trees. A new ROM/kernel build and
post-installation hardware tests have not been performed for this update.

### Bluetooth calls

- Removed unsupported APTX_PLUS selection from the SoundWire and SLIMbus codec interfaces, completing the earlier SoundWire-only repair. Both tables retain `MIHC=14` and `NO_CODEC=15` (`sm8850-modules`: `55bae831b819`).
- This targets the codec-ID mismatch associated with SCO startup failures and DSP assertions. Resolution of call noise and hangs still requires a rebuilt kernel and device testing.

### Kernel, display and device trees

- Restored the stock MCA boost-source ordering for OTG, wireless and reverse charging (`sm8850`: `473a3aa0e0c2`).
- Hardened MiTEE parameter limits, supplicant error handling, memory/task cleanup and worker failure recovery (`sm8850`: `496d036905c3`).
- Removed the unused USB audio QSRAM probe dependency (`sm8850`: `0f5b34b421d7`).
- Added P11U doze suspend HBM/LBM command handling and aligned the four panel variants with OS4.0.8. The driver and DT changes must be used together (`sm8850-modules`: `6e1024ddea12`; `sm8850-devicetrees`: `2d966c656621`).
- Moved normal Wi-Fi wake interrupt messages to debug level (`sm8850-modules`: `a2483f5dc741`).
- Restored stock Wi-Fi RF clock and MSI-X settings (`sm8850-devicetrees`: `fe0de3705ff7`).
- Added the modem BCL cooling endpoint and aligned DMIC drive strength and flash limits with stock (`sm8850-devicetrees`: `28b0297b422f`, `342e297518b7`).

### USB webcam and Google apps

- SystemUI now queries UVC gadget support through UsbService. Removed its direct vendor-property SELinux grant to satisfy neverallow checks. These are paired changes (`frameworks/base`: `2be0b5b658be`; `sm8850-common`: `a9eccb56b28c`).
- Saved the Google app selection, optional communications suite/AI Core, associated overlays and Google dialer/SMS/gallery defaults (`vendor/pixel/gms`: `309f8009007d`).

### LunarisDolby

- Bundled the offline AutoEQ catalogue and moved catalogue refresh into the background (`374b208`).
- Added saved device profile management and deferred reset for disconnected devices (`8fa251f`).
- Added optional graphic-EQ headroom protection while retaining the requested curve (`8d8108b`).
- Added validated full settings backup and restore (`2c0a602`).
- The Dolby commits above are in `vendor/lunaris/dolby` and were already committed before this update.

### Validation

- Host C checks passed for the codec IDs and mixer labels. All four modified Bluetooth files match the final contents of Xiaomi upstream commit `00d51b1`.
- Earlier source/host checks covered MiTEE error paths, DSI command-table alignment, DT compilation and 144 selected stock panel property values. UVC policy checks also passed during development.
- Whitespace checks passed; the added Google app module definitions exist and the overlay XML parses.
- These checks do not establish device runtime stability. Bluetooth call quality, AOD transitions and the other kernel/DT changes need testing after rebuilding.
- Linux 6.18 migration is a separate experimental project and is not included in this 6.12 update.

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
