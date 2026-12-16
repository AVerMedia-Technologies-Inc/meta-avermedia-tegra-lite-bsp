#require conf/machine/include/agx-orin.inc
require conf/machine/include/avermedia_carrier_board.inc
#require conf/machine/include/devkit-audio.inc

# L4T 39.2.1 p3701.conf.common adds swiotlb=2048; meta-tegra's agx-orin.inc
# KERNEL_ARGS does not carry it yet.
KERNEL_ARGS:append = " swiotlb=2048"

include conf/machine/include/d315-full.inc
