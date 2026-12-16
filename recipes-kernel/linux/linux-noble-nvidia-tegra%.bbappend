# Fixed directory name: this append also applies to the -rt recipe, whose PN differs.
FILESEXTRAPATHS:prepend:avermedia := "${THISDIR}/linux-noble-nvidia-tegra:"

SRC_URI:append:avermedia = " file://0001-patch-from-JetPack-7.2.1-Lite-L4T_src-kernel.patch"

# Records the compiled kernel sources in the SBOM, so CVE checkers skip CVEs in files that are not built.
SPDX_INCLUDE_COMPILED_SOURCES:avermedia = "1"
