# The avermedia override applies the appends of this layer to the AVerMedia
# carrier boards only. Each machine sets AVT_CARRIER_BOARD to its settings/
# directory name.
MACHINEOVERRIDES =. "avermedia:"

MACHINE_EXTRA_RRECOMMENDS += "kernel-module-xhci-pci kernel-module-spidev"
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-uas kernel-module-nvadsp"
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-iwlwifi kernel-module-iwldvm kernel-module-iwlmvm linux-firmware-iwlwifi"
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-btusb kernel-module-btintel linux-firmware-ibt"

MACHINE_EXTRA_RRECOMMENDS += "kernel-module-xhci-pci-renesas"
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-tpm-ftpm-tee"
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-pl2303 kernel-module-cp210x"
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-can kernel-module-can-raw kernel-module-can-bcm kernel-module-can-gw"

MACHINE_EXTRA_RDEPENDS += "avermedia-system-init"

# AVerMedia system services. Each board appends the services it uses.
AVER_PROJECT_MODE = ""

# add fan RPM driver
TEGRA_OOT_ALL_DRIVER_PACKAGES:append = " \
    nv-kernel-module-gpio-tachometer \
"

PREFERRED_VERSION_libgpiod = "1.6.5"

# Camera selection arrives as two ids, set by build.sh through the kas
# local_conf_header or by hand in local.conf.

# AVT_CAMERA names an overlay-only camera, declared as an AVT_CAMERA_OVERLAY
# flag by the board.
def avt_camera_dtbo(d):
    cam = d.getVar('AVT_CAMERA')
    if not cam:
        return ''
    dtbo = d.getVarFlag('AVT_CAMERA_OVERLAY', cam)
    if not dtbo:
        bb.fatal('Unknown AVT_CAMERA %s for machine %s' % (cam, d.getVar('MACHINE')))
    return ' ' + dtbo

TEGRA_PLUGIN_MANAGER_OVERLAYS:append = "${@avt_camera_dtbo(d)}"

# AVT_CAMERA_LAYER names a camera module layer, whose include is reachable once
# that layer is in bblayers.conf.
def avt_camera_layer_inc(d):
    layer = d.getVar('AVT_CAMERA_LAYER')
    if not layer:
        return 'conf/machine/include/camera-none.inc'
    return 'conf/machine/include/camera-%s.inc' % layer

require ${@avt_camera_layer_inc(d)}

# The Full BSP layer adds its machine settings here. Without that layer, the include is skipped.
include conf/machine/include/avermedia-full.inc
