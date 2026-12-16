FILESEXTRAPATHS:prepend:avermedia := "${THISDIR}/${PN}:"

SRC_URI:append:avermedia = " file://0001-patch-from-JetPack-7.2.1-Lite-L4T_src-hardware.patch \
            file://0002-patch-from-JetPack-7.2.1-Lite-L4T_src-nvidia-oot.patch \
            "

# Use the in-tree spi-tegra210-quad, as the JetPack noble kernel does.
EXTRA_OEMAKE:append:avermedia = " NV_OOT_SPI_TEGRA210_QUAD_SKIP_BUILD=y"
TEGRA_OOT_BASE_DRIVERS:remove:avermedia = "${KERNEL_MODULE_PACKAGE_PREFIX}kernel-module-spi-tegra210-quad"
RDEPENDS:${PN}-base:append:avermedia = " kernel-module-spi-tegra210-quad"
