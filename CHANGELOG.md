# GT-N5120 changelog

## Unreleased

- Fixed KernelSU Manager recognition and verified root access for an explicitly authorized ADB shell under SELinux Enforcing.
- Limited input current on a standard PC USB data port to 500 mA while honoring lower charging settings. Repeated ADB/MTP switching and a 4 MiB MTP round trip passed on the test device.
- Raised the board input limit to 2,000 mA for supported charging sources. A 2 A mains adapter reached 2 A on an external meter. After returning to the PC, the charger reported a 500 mA input limit and MTP transfers passed again.
