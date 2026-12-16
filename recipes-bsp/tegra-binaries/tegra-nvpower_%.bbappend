# A machine listing more than one KERNEL_DEVICETREE accepts several module SKUs,
# so nvpower.sh has to resolve the SKU at boot and symlink /etc/nvpmodel.conf and
# /etc/nvfancontrol.conf to the matching config: keep the upstream symlink helpers
# in place there. Kept in sync with the tegra-nvpmodel-base and tegra-nvfancontrol
# bbappends, which install the full set of configs those helpers pick from.
SYMLINK_PATCH = "file://0001-Remove-symlink-creation-functions.patch"

python () {
    if 'avermedia' not in d.getVar('OVERRIDES').split(':'):
        return
    if len((d.getVar('KERNEL_DEVICETREE') or "").split()) <= 1:
        return
    patch = d.getVar('SYMLINK_PATCH')
    src_uri = d.getVar('SRC_URI').split()
    if patch not in src_uri:
        bb.warn("%s no longer carries %s; the symlink helpers may already be gone" % (d.getVar('PN'), patch))
        return
    src_uri.remove(patch)
    d.setVar('SRC_URI', ' '.join(src_uri))
}

FILESEXTRAPATHS:prepend:avermedia := "${THISDIR}/tegra-nvpower:"

# Thor P4071-based boards: cycle Type-C VBUS once per boot so USB 3 devices enumerate at SuperSpeed.
SRC_URI:append:avermedia = " file://0002-nvpower-cycle-Type-C-VBUS-after-xHCI-bind.patch"
RDEPENDS:${PN}:append:avermedia = " i2c-tools"
