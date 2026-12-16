require conf/machine/p3509-a02-p3767-0000.conf
require conf/machine/include/avermedia_carrier_board.inc
include conf/machine/include/d131s-full.inc

# Discrete TPM (tcg,tpm_tis-spi)
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-tpm-tis kernel-module-tpm-tis-core kernel-module-tpm-tis-spi"
# Gigabit Ethernet controllers: Realtek RTL8168 (PCIe)
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-r8168"