# GT-N5120 LineageOS 21 changelog

## 2026-12-07 experimental release

- Correct early RADIO and TOMBSTONES setup and prepare Qualcomm Sahara staging before QCKS starts.
- Use the common Exynos4 LTE RIL initialization and APN compatibility path.
- Route normal calls through the scoped QMUX audio endpoint and correct DeskDock mixer route names.
- Update the Exynos4 startup image with a guarded backup, restore operation and persistent opt-out.

Build `eng.html64.20261207.202141` passed SELinux Enforcing boot, cold and warm SIM startup, LTE data, SMS in both directions and normal call audio. The automatic logo install, restore and re-enable were verified on hardware. An indoor GNSS 3D fix was confirmed on this build. DeskDock and overnight sleep with SIM passed on earlier N5120 builds.

Bluetooth HCI timeouts persist on the test device. Bluetooth calls, outdoor 3D GPS and overnight sleep with SIM on this exact build remain unverified.
