# GT-N5120 LineageOS 21 changelog

## 2026-12-26 — Galaxy Note 8.0 LTE

[Release](https://github.com/html6405/android_device_samsung_n5120/releases/tag/21.0-20261226-n5120) · [ROM](https://github.com/html6405/android_device_samsung_n5120/releases/download/21.0-20261226-n5120/21.0-20261226-HTML6405-n5120.zip) · [SHA-256](https://github.com/html6405/android_device_samsung_n5120/releases/download/21.0-20261226-n5120/21.0-20261226-HTML6405-n5120.zip.sha256) · [Previous public build](https://github.com/html6405/android_device_samsung_n5120/releases/tag/21.0-20261207-n5120)

Build `eng.html64.20261226.015259` for **GT-N5120 only**, Android 14. Security patch level: **2024-08-05**.

### Changes since December 7

- Added manual analog dock selection during calls. The audio HAL now keeps the call path and the tablet microphone active on this route. The previous package already supported dock media audio.
- Switched to the shared Exynos4 LTE modem startup sequence. It checks modem readiness and APN mounts before starting the radio interface. A missing modem dump partition no longer blocks Android startup.
- Increased zRAM from 400 MiB to 1 GiB and enabled kernel quota support. Removed the serial console from the boot arguments.
- Moved Wi-Fi sleep controls to a dedicated service and prepared WLAN calibration before Android enables Wi-Fi. Adjusted GPS service permissions for its lock file and FIFO.
- Added a separate Bluetooth profile for comparison. The ROM still uses the shared Exynos4 Bluetooth configuration. Controller timeouts remain open.

### December 26 package checks

- The ZIP passed whole-file signature and archive checks. After a clean installation from LineageOS 23.2, the installed boot image matched the package and SYSTEM reported the expected build. Android ran with SELinux Enforcing. Direct updates from December 7 were not tested.
- A cold start with a SIM reached the network. LTE data worked with Wi-Fi off, including mobile browsing after a call. Sending and receiving SMS, regular calls, speakerphone, selecting the analog dock during a call and undocking passed. The call network was not recorded, so VoLTE remains unverified.
- The tablet spent 90 minutes 45 seconds in suspend out of 96 minutes 47 seconds on battery with a SIM. Voice and data were in service after wake. With Wi-Fi off, all three LTE probes succeeded after reconnecting USB. No modem reset or crash was observed during this interval.
- Wi-Fi reconnected after a toggle and on screen wake. GPS provided five location reports, with a first fix in about 2.25 seconds in this test. Outdoor 3D positioning was not checked.
- The rear camera produced a 2560 × 1920 JPEG and the front camera a 1280 × 960 JPEG. Both decoded successfully. A four-second 1920 × 1080 AVC recording played in the gallery via `OMX.SEC.AVC.Decoder`. Rotation, automatic brightness and analog media docking passed.

### Known issues

- **Keep Bluetooth off.** Enabling it caused four HCI command timeouts on `0x080F` (`WRITE_DEFAULT_LINK_POLICY_SETTINGS`) and a native Bluetooth crash. We left it off. Bluetooth audio remains unverified. A Wi-Fi reconnection attempt also timed out during this test. The cause of that overlap is unknown.
- The first boot entered Safe Mode. The cause is unknown. A normal reboot and a cold boot with a SIM succeeded.
- Media can route to an analog dock with an empty headphone jack. SELinux denials were logged for the sensor startup script and Wi-Fi module identification. Rotation, brightness and Wi-Fi worked on this tablet.
- Overnight standby with a SIM and external storage adoption still need checks on this package.

### 2026-12-07 experimental release

[Original release, ROM and source supplement](https://github.com/html6405/android_device_samsung_n5120/releases/tag/21.0-20261207-n5120). The following notes apply only to that earlier build.

- Correct early RADIO and TOMBSTONES setup and prepare Qualcomm Sahara staging before QCKS starts.
- Use the common Exynos4 LTE RIL initialization and APN compatibility path.
- Route normal calls through the scoped QMUX audio endpoint and correct DeskDock mixer route names.
- Update the Exynos4 startup image with a guarded backup, restore operation and persistent opt-out.

Build `eng.html64.20261207.202141` passed SELinux Enforcing boot, cold and warm SIM startup, LTE data, SMS in both directions and normal call audio. The automatic logo install, restore and re-enable were verified on hardware. An indoor GNSS 3D fix was confirmed on this build. DeskDock and overnight sleep with SIM passed on earlier N5120 builds.

Bluetooth HCI timeouts persist on the test device. Bluetooth calls, outdoor 3D GPS and overnight sleep with SIM on this exact build remain unverified.
