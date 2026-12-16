require conf/machine/include/avermedia_carrier_board.inc

# Audio codec
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-snd-soc-rt5616"

# 6-axis IMU (invensense,icm42607)
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-inv-icm42607-i2c"

# Temperature sensor (ti,tmp4xx)
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-tmp401"

# Discrete TPM (tcg,tpm_tis-spi)
MACHINE_EXTRA_RRECOMMENDS += "kernel-module-tpm-tis kernel-module-tpm-tis-core kernel-module-tpm-tis-spi"

# enable avermedia system service
AVER_PROJECT_MODE:append = " enable-mgbe enable-audio"

# PMU_INT stays asserted, so the PMIC RTC wake source ends SC7 at once. Timed wake uses rtc1.
AVER_PROJECT_MODE:append = " enable-rtc-nowakeup"

include conf/machine/include/d331-full.inc
