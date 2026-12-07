# Samsung Galaxy Note 8.0 — GT-N5120

## LineageOS 21 / Android 14

The first experimental LineageOS 21 build is documented in the [GT-N5120 December 7 prerelease](https://github.com/html6405/android_device_samsung_n5120/releases/tag/21.0-20261207-n5120). The release candidate passed cold and warm starts with a SIM, LTE data, SMS in both directions and normal call audio under SELinux Enforcing. The release build achieved an indoor GNSS 3D fix. DeskDock audio was verified during bring-up. Bluetooth controller timeouts remain on the test tablet, and outdoor 3D GNSS is pending. See [CHANGELOG.md](CHANGELOG.md) for the exact build and test coverage.

## Start logo restore

On the December 7 build, an authorized root shell can run `setprop ctl.start param_restore` to restore the saved logo and opt out of automatic logo updates. Confirm the service completes, then reboot to see the restored logo.

To re-enable the Ex4 logo, remove `/data/vendor/param-logo/disabled` as root and run `setprop ctl.start param`. The original backup is retained. The next reboot shows the installed logo.

See the [shared Kona overview](https://github.com/html6405/android_device_samsung_kona-common/tree/lineage-21.0-2026) for the other model variants.
