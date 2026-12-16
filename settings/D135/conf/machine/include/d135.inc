require conf/machine/p3509-a02-p3767-0000.conf
require conf/machine/include/avermedia_carrier_board.inc
include conf/machine/include/d135-full.inc

# 6-axis IMU (invensense,iam20680)
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-inv-mpu6050-i2c"
# Gigabit Ethernet controllers: Realtek RTL8168 (PCIe)
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-r8168"