require conf/machine/p3509-a02-p3767-0000.conf
require conf/machine/include/avermedia_carrier_board.inc
include conf/machine/include/d115-full.inc

# Gigabit Ethernet controllers: ASIX AX88179 (USB 3.0) and Realtek RTL8168 (PCIe)
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-ax88179-178a"
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-r8168"
