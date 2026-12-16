require conf/machine/include/avermedia_carrier_board.inc

# Gigabit Ethernet controller
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-ax88179-178a"

# Temperature sensor (ti,tmp4xx)
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-tmp401"

# Discrete TPM (tcg,tpm_tis-spi)
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-tpm-tis kernel-module-tpm-tis-core kernel-module-tpm-tis-spi"

# enable avermedia system service
AVER_PROJECT_MODE:append = " enable-mgbe"

include conf/machine/include/d333-full.inc
