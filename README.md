# LineageOS 23.2 for Samsung Galaxy Note 8.0 (LTE)

Device tree for **GT-N5120**. See [GitHub releases](https://github.com/html6405/android_device_samsung_n5120/releases) for model-specific ROM downloads, checksums, installation instructions and known issues. Back up your data and verify at least 2 GiB of physical SYSTEM capacity before installing.

## Optional app stores

For new LineageOS 23.2 builds, Aurora Store is installed separately. Download [Aurora Store from F-Droid](https://f-droid.org/packages/com.aurora.store/) if you want to use it on Vanilla or with microG Companion. If you prefer the original Google Play Store, use the matching [Exynos4 microG add-on](https://github.com/html6405/exynos4-microg-installer/releases) listed for your device and ROM.

## Optional microG

The [unified microG preview with the original Google Play Store](https://github.com/html6405/exynos4-microg-installer/releases/tag/v0.1.0-phonesky-unified-preview2) includes the GT-N5120 on LineageOS 23.2. Google sign-in and Play Store app installation were verified. Check the release notes for the tested recovery and SYSTEM layout. The tested OTA to build 1797893441 preserved the installed microG and Play Store add-on.

The ROM is Vanilla. See [Kona installation guidance](https://github.com/html6405/android_device_samsung_kona-common/tree/lineage-23.2#optional-microg) and the [microG installer releases](https://github.com/html6405/exynos4-microg-installer/releases) for Companion and original Google Play Store variants.

The [unified microG Services and Companion preview](https://github.com/html6405/exynos4-microg-installer/releases/tag/v0.1.0-companion-unified-preview) also lists an N5120 profile. This package was tested on I9300 with Companion installed as a regular app. The exact Companion release still awaits N5120 validation.

## Installation and known issues

The ROM requires at least 2 GiB of physical SYSTEM space. The release candidate was tested with TWRP 3.6.0_9-0 on a GT-N5120 with a 2560 MiB SYSTEM partition. If recovery reports a smaller layout, check the exact model and supported profiles in [Exynos4 repartitioning](https://github.com/html6405/exynos4-repartition#device-support).

Build 1797893441 runs with SELinux Enforcing. During a call, the Dock option appears when the analog dock is detected and its audio output is available. You can manually switch between Dock and Speaker. Removing an active dock returns the call to Speaker. Call volume adjustment works on the analog dock and the speaker, with coarse steps.

Bluetooth remains experimental on GT-N5120. The Bluetooth service can restart after an HCI command timeout. Reformatting an already adopted microSD card as internal storage in one step can stall if an old mount remains active.

## Sources

The [shared Kona device tree](https://github.com/html6405/android_device_samsung_kona-common) holds the configuration common to the Galaxy Note 8.0 variants. The target branch for this release series is `lineage-23.2`.
