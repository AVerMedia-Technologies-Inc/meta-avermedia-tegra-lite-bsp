# Release notes

## AVERMEDIA_YOCTO-R4.1.11.7.2.1.0 (2026-12-16)
- First release of `meta-avermedia-tegra-lite-bsp`, the Lite BSP of AVerMedia
  JetPack R4.1.11.7.2.1:
  - The machines of all carrier boards: D115, D115S, D115W, D131, D131S, D133,
    D133S, D135, D137, D315, D317, D317+ETH, D317+USB, D331, D333
  - Device trees, BPMP device trees, pinmux and flash configuration
  - TPM, TMP432 temperature sensor, ICM42607 IMU and fan tachometer
  - D135 CAN, D317 Type-C (PI5USB31213A), PCIe C7 and 10G Ethernet,
    D331 audio (ALC5616), MGBE initialization
  - NVIDIA fixes: Thor T5000 / T4000 PCN, QSPI driver, UEFI serial console and
    USB 3, D331 Type-C USB 3 after cold boot (NVIDIA Bug 6380424)
  - Orin NX/Nano: Block flashing unsupported module/mode combinations
  - D331: RT kernel command line that isolates CPUs 8-13 (RT kernel only)
  - D331: Fix SC7 suspend waking up immediately
  - D331/D333: Fix MGBE traffic stalling for seconds when threaded NAPI is
    enabled
  - D331: Select MGBE 10G/25G with `build.sh -q 10|25` or `AVT_MGBE_SPEED`,
    as on the D333
  - Fix Intel BE200 Wi-Fi not being detected
  - D317: Fix USB 3 device on USB-C2 (J63) linking at USB 2.0 after warm
    reboot
  - D115W/D115S: Fix USB 3 device on Type-A ports linking at USB 2.0 after
    boot
  - `systemd-networkd-wait-online` finishes when any link is online, so a
    port without a cable does not delay boot for 2 min
- The image reports the BSP release with a `_LITE` suffix in
  `/etc/avt_tegra_release`
- The image SBOM records the compiled kernel sources. CVE checkers such as
  `sbom-cve-check` use this list to ignore kernel CVEs in files that are not
  built.
