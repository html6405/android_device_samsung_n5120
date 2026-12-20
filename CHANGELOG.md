# GT-N5120 changelog

## LineageOS 23.2 — 2026-12-20 (build 1797781999)

- Added manual analog dock routing during calls. The Dock option appears when the station and its audio output are available. Docking preserves the speaker route, and undocking during a Dock call returns audio to the speaker. Verified on build 1797781999.
- Fixed KernelSU Manager recognition and verified root access for an explicitly authorized ADB shell under SELinux Enforcing.
- Limited input current on a standard PC USB data port to 500 mA while honoring lower charging settings. Repeated ADB/MTP switching and a 4 MiB MTP round trip passed on the test device.
- Raised the board input limit to 2,000 mA for supported charging sources. A 2 A mains adapter reached 2 A on an external meter. After returning to the PC, the charger reported a 500 mA input limit and MTP transfers passed again.

- Starts with SELinux Enforcing and the shared Qualcomm LTE startup. The candidate reached SIM LOADED and the baseband was available.
- Preserved all 14 checked microG and Play Store SYSTEM files in the tested OTA.

### Known issue

- Bluetooth can crash during initialization after an HCI command timeout.
