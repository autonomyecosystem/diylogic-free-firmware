# DIYLOGIC Free Firmware

DIYLOGIC is a local ESP32 controller for RF 433 MHz devices, automation
scenarios, diagnostics, Modbus TCP and a browser-based setup portal.

This public repository contains only the flashable Free firmware packages. The
shared firmware source, HOME and INDUSTRIAL editions, customer data, secrets
and private keys remain in the private repository.

## Release

These packages were built from commit `be5c94cd80ec27ff8fbfbdecce9af6d130ecb0bf`
(`fix: stabilize first-boot wifi provisioning`) with common build ID
`be5c94cd80ec`. Both artifacts passed the firmware size and manifest CI
validation. The ESP32-S3 captive-portal provisioning, DHCP, persistence and
power-cycle checks were also exercised on hardware. The classic ESP32 package
is a reproducible build from the same source commit; long-duration production
soak and signed-release gates remain outside this binary-only publication.

Always use the `manifest.json` in the same target directory as its binaries.
It is authoritative for firmware version, compatibility schema, flash offsets,
sizes and SHA-256 values.

## Supported targets

| Target | Board profile | Application image |
| --- | --- | --- |
| ESP32 | Generic ESP32 / Wemos D1 Mini ESP32 | `diylogic-free-esp32.bin` |
| ESP32-S3 | DIYLOGIC S3 FH4R2 / generic ESP32-S3 | `diylogic-free-esp32s3.bin` |

Each target directory contains:

- `bootloader.bin`
- `partitions.bin`
- `ota_data_initial.bin`
- the target application `.bin`
- `manifest.json`

For a factory flash, use the offsets declared by that target's manifest. Verify
all SHA-256 values after download; do not mix parts between targets.

## Wi-Fi first boot

With no stored credentials, the device starts the `DIYLOGIC` captive access
point and serves the setup portal at `http://192.168.4.1/`. After provisioning,
the credentials are persisted and the access point is stopped. A network
interface that cannot complete DHCP may be a host adapter or driver limitation;
verify with another Wi-Fi adapter before diagnosing the firmware.

## License and source

DIYLOGIC Free firmware is distributed under the terms accompanying the product
release. Binary redistribution does not grant access to the private source
tree or to the licensed commercial editions.
