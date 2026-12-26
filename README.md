# Samsung Galaxy Note 8.0 — GT-N5120

Unofficial **LineageOS 21 / Android 14** for the Samsung Galaxy Note 8.0 LTE (**GT-N5120**, `konalte`), maintained by [html6405](https://github.com/html6405). GT-N5100 and GT-N5110 require [different packages](https://github.com/html6405/android_device_samsung_kona-common/tree/lineage-21.0-2026).

## December 26, 2026 release

**Leave Bluetooth off on this build.** The controller repeatedly timed out when we enabled it on the test tablet, and the Bluetooth service crashed. Bluetooth media playback and Bluetooth calls remain unverified.

- [Release notes](https://github.com/html6405/android_device_samsung_n5120/releases/tag/21.0-20261226-n5120) · [Download the ROM](https://github.com/html6405/android_device_samsung_n5120/releases/download/21.0-20261226-n5120/21.0-20261226-HTML6405-n5120.zip) · [SHA-256 file](https://github.com/html6405/android_device_samsung_n5120/releases/download/21.0-20261226-n5120/21.0-20261226-HTML6405-n5120.zip.sha256)
- [Changes since December 7](CHANGELOG.md) · [Previous prerelease](https://github.com/html6405/android_device_samsung_n5120/releases/tag/21.0-20261207-n5120) · [All releases](https://github.com/html6405/android_device_samsung_n5120/releases)

`21.0-20261226-HTML6405-n5120.zip` (691,194,116 bytes) · `eng.html64.20261226.015259`

```text
8c0be664c403be4b2cdd3957809671c87b1ca096996c459c4445420eedfc3c57
```

This experimental build reports the **August 5, 2024** security patch level. Android booted with SELinux Enforcing. The policy allows permissive domains for `backuptool` and `su`.

## Installation

Back up personal files, EFS and PARAM off the tablet. Verify the model, ZIP checksum and partition sizes in a GT-N5120 recovery. The installer writes a **1,536 MiB SYSTEM** image, a **500 MiB vendor** image on **HIDDEN** and a boot image to **BOOT**. It does not repartition the tablet. The test tablet had 2.5 GiB SYSTEM, 560 MiB HIDDEN and 8 MiB BOOT.

We installed this ZIP through TWRP 3.6.0_9-0 after resetting user data and clearing SYSTEM on a tablet previously running LineageOS 23.2. The reset preserved internal media. Do not downgrade Android 16 to Android 14 with the old app data in place. We did not test a direct update from the December 7 release, automatic OTA delivery or add-on preservation.

The first boot entered Safe Mode for an unknown reason. A normal restart and a later cold start with a SIM both reached normal mode. If Safe Mode appears, restart once with the volume buttons released.

## What we tested

- The SIM registered on cold boot. LTE mobile data, incoming and outgoing SMS, normal calls, speakerphone and call audio through the analog dock passed. A webpage loaded over mobile data after the call. These results do not establish VoLTE support.
- With Wi-Fi and Bluetooth off and a SIM inserted, the tablet spent about 91 of 97 minutes on battery in suspend. We verified LTE data after waking and reconnecting USB. This short run cannot predict overnight drain.
- Wi-Fi reconnected after toggling the radio and waking the display. GPS delivered position fixes. Both cameras took photos. A short 1080p video recorded and played back through the hardware decoder. Automatic rotation and brightness worked.

The dock can take media audio even when its headphone jack is empty. The [changelog](CHANGELOG.md) includes the Bluetooth errors, Wi-Fi observations, remaining checks and December 7 test history.

## Boot logo and storage

On a recognized PARAM layout the ROM can update the logo after Android boots. The December 7 build verified automatic installation, restoration and opt-out on hardware. We did not repeat the restore test on December 26.

On the December 7 build, an authorized root shell can run `setprop ctl.start param_restore` to restore the saved logo and opt out of automatic logo updates. Confirm the service completes, then reboot to see the restored logo.

To re-enable the Ex4 logo, remove `/data/vendor/param-logo/disabled` as root and run `setprop ctl.start param`. The original backup is retained. The next reboot shows the installed logo.

This TWRP reset retained old adopted-storage records, so Android reported missing SD cards after installation. Keep the entries for any cards you still need. Forgetting a card discards its decryption key.
