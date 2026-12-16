# OpenEmbedded/Yocto Lite BSP layer for AVerMedia Jetson Carrier Boards

- AVerMedia BSP release: AVERMEDIA_YOCTO-R4.1.11.7.2.1.0
- Jetson Linux release: R39.2.1
- JetPack release: 7.2.1

This layer brings up the AVerMedia carrier boards with their public
peripherals: device trees, flash configuration, kernel and out-of-tree driver
patches, and the target services of the board. The image reports the BSP
release with a `_LITE` suffix in `/etc/avt_tegra_release`, for example
`AVERMEDIA_YOCTO_LITE-R4.1.11.7.2.1.0`.

The Full BSP layer, `meta-avermedia-tegra-bsp`, goes on top of this layer. It
adds the AVerMedia proprietary peripherals, tuning and AVerMedia tools. Its
repository is private; [contact AVerMedia][support] for access. The README of
the `avermedia-jetson-yocto` repository compares the features and enhancements
of the Lite and the Full BSP.

Carrier boards supported:

- D115, D115S, D115W — Jetson Orin NX / Orin Nano (p3767)
- D131, D131S — Jetson Orin NX / Orin Nano (p3767)
- D133, D133S — Jetson Orin NX / Orin Nano (p3767)
- D135, D137 — Jetson Orin NX / Orin Nano (p3767)
- D315 — Jetson AGX Orin 32GB/64GB and Industrial 64GB (p3701)
- D317, D317+ETH, D317+USB — Jetson AGX Orin 32GB/64GB and Industrial 64GB (p3701)
- D331, D333 — Jetson AGX Thor T5000 / T4000 (p3834)

Standard peripherals, on the carrier boards that have them:

- TPM, TMP432 temperature sensor, ICM42607 IMU and fan tachometer
- D135: CAN
- D317: Type-C (PI5USB31213A), PCIe C7 and 10G Ethernet
- D331: Audio (ALC5616)
- D331, D333: QSFP MGBE at 10G or 25G

Super mode is offered for the modules that support it. A machine name carries
the module variant as a suffix, e.g. `jetson-orin-d137-super`,
`jetson-agx-orin-d317ao-eth-industrial`, `jetson-agx-thor-t4000-d333`.

This layer depends on:

```
URI: https://github.com/OE4T/meta-tegra
branch: wrynose
LAYERSERIES_COMPAT: blacksail wrynose

URI: https://github.com/openembedded/meta-openembedded
layers: meta-oe
branch: wrynose
```

The `avermedia-jetson-yocto` repository builds images with this layer: it holds
`build.sh` and the kas configuration of each release, which pins this layer and
the upstream layers it is tested with. `./build.sh -a --lite` builds with this
layer only. Its README gives the build steps and the release and branch scheme.

## Using the layer in your own build

The layer goes at the root of its repository, so a build adds the repository
as one layer. With kas:

```
repos:
  meta-avermedia-tegra-lite-bsp:
    url: https://github.com/AVerMedia-Technologies-Inc/meta-avermedia-tegra-lite-bsp.git
    tag: AVERMEDIA_YOCTO-R4.1.11.7.2.1.0
    commit: <commit of the tag>
    path: layers/meta-avermedia-tegra-lite-bsp
```

Take the meta-tegra commit and the other layer commits from `kas/avermedia.yml`
of the latest `avermedia-jetson-yocto` release that pins this layer at
`tag: AVERMEDIA_YOCTO-R4.1.11.7.2.1.0`. That combination is the tested one.

### Machines

Set `MACHINE` to one of the machines in `settings/<BOARD>/conf/machine/`:

| Carrier board | Machines |
|---|---|
| D115, D115S, D115W | `jetson-orin-d115`, `jetson-orin-d115s`, `jetson-orin-d115w`, each also with `-super` |
| D131, D131S | `jetson-orin-d131`, `jetson-orin-d131s`, each also with `-super` |
| D133, D133S | `jetson-orin-d133`, `jetson-orin-d133s`, each also with `-super` |
| D135, D137 | `jetson-orin-d135`, `jetson-orin-d137`, each also with `-super` |
| D315 | `jetson-agx-orin-d315ao`, `-industrial`, `-super` |
| D317 | `jetson-agx-orin-d317ao`, `-industrial`, `-super` |
| D317+ETH | `jetson-agx-orin-d317ao-eth`, `-industrial`, `-super` |
| D317+USB | `jetson-agx-orin-d317ao-usb`, `-industrial`, `-super` |
| D331 | `jetson-agx-thor-d331` (T5000), `jetson-agx-thor-t4000-d331` (T4000) |
| D333 | `jetson-agx-thor-d333` (T5000), `jetson-agx-thor-t4000-d333` (T4000) |

The layer changes the meta-tegra recipes only for these machines. Other
Jetson machines in the same build stay as meta-tegra supplies them. A machine
of your own that requires one of these machine configurations gets the same
carrier board support, whatever its name.

### Board options

Set these in `local.conf` (with kas, in `local_conf_header`). A board ignores
the variables that it does not list.

| Variable | Boards | Values |
|---|---|---|
| `AVT_MGBE_SPEED` | D331, D333 | `10G` (default) or `25G`. D333 links at 25G only with a QSFP28 active cable |

### Distro and image

- The distro has to use systemd: the target services of this layer are systemd
  units.
- The layer adds its target services through `MACHINE_EXTRA_RDEPENDS`, and
  its kernel modules and firmware through `MACHINE_EXTRA_RRECOMMENDS`. The
  image must not set `NO_RECOMMENDATIONS = "1"` or exclude these kernel
  modules and firmware with `BAD_RECOMMENDATIONS`.
- Both variables add packages through `packagegroup-base`. An image that
  installs only `packagegroup-core-boot`, such as `core-image-minimal`, does
  not get these packages.

## Layer contents

- `conf/machine/include/` — configuration shared by every AVerMedia carrier
- `settings/<BOARD>/` — per carrier board: machine configurations, the board
  setup script of `build.sh`, and device tree sources
- `recipes-bsp/` — appends to the meta-tegra recipes, carrying the AVerMedia
  hardware configuration and the NVIDIA fixes that have not reached meta-tegra
  yet
- `recipes-kernel/` — kernel and out-of-tree driver patches for the AVerMedia
  carrier boards
- `recipes-support/` — the services and configs of the carrier boards on the
  target

## License

All metadata is MIT licensed unless otherwise stated. Source code included in
tree for individual recipes is under the LICENSE stated in each recipe (.bb
file) unless otherwise stated. The MIT text is in `COPYING.MIT`. Kernel patches
under `recipes-kernel/` are GPL-2.0-only. UEFI patches under `recipes-bsp/uefi/`
are BSD-2-Clause-Patent.

The BPMP DTBs in `settings/<board>/patch/bootloader/generic/` are NVIDIA BPMP
device trees (`LicenseRef-NvidiaProprietary`). They are licensed under the
NVIDIA Tegra Software License Agreement, as the meta-tegra `tegra-bootfiles`
recipe that installs them.

The authoritative per-package license mapping is the license manifest generated
by the build. To have it and the license texts land in the rootfs, set in your
distro or local configuration:

```
COPY_LIC_MANIFEST = "1"
COPY_LIC_DIRS = "1"
```

[support]: https://professional.avermedia.com/support/technical-support
