FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

# The flash uses the native recipe, which has no machine overrides, so
# AVT_CARRIER_BOARD selects the AVerMedia carrier boards. The patches are added
# here, so the task signatures of other machines stay the same.
python () {
    if not d.getVar('AVT_CARRIER_BOARD'):
        return
    d.appendVar('SRC_URI', ' \
        file://0001-flash-helper-preserve-external-CHIP_SKU.patch \
        file://0002-flash-helper-string-compare-board-id-sku.patch \
        file://0003-flash-helper-module-sku-firmware-selection.patch \
        file://0004-flash-helper-select-Thor-T5000-PMIC-config-by-FAB.patch \
        file://0005-flash-helper-stop-on-unsupported-module-SKU.patch \
    ')
}
