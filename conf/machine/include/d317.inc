require conf/machine/include/avermedia_carrier_board.inc

# L4T 39.2.1 p3701.conf.common adds swiotlb=2048; meta-tegra's agx-orin.inc
# KERNEL_ARGS does not carry it yet.
KERNEL_ARGS:append = " swiotlb=2048"

# Audio codec
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-snd-soc-rt5640"

# 6-axis IMU (invensense,icm42607)
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-inv-icm42607-i2c"

# Temperature sensor (ti,tmp4xx)
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-tmp401"

# USB Type-C CC logic (nvidia,pi5usb)
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-pi5usb31213a"

# Discrete TPM (tcg,tpm_tis-spi)
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-tpm-tis kernel-module-tpm-tis-core kernel-module-tpm-tis-spi"
