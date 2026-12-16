# A machine listing more than one KERNEL_DEVICETREE accepts several module SKUs,
# so the SKU is only known once the board boots and reports its device-tree
# compatible string. Install every config matching the ${NVFANCONTROL} prefix and
# let nvpower.sh symlink /etc/nvfancontrol.conf to the right one on first boot. A
# machine pinned to a single device tree keeps the upstream single-config layout.
# Kept in sync with the tegra-nvpmodel-base and tegra-nvpower bbappends.
AVT_MODULE_SKU_RUNTIME = ""

python () {
    if len((d.getVar('KERNEL_DEVICETREE') or "").split()) > 1:
        d.setVar('AVT_MODULE_SKU_RUNTIME', '1')
}

do_install:avermedia() {
    install -d ${D}${sbindir}
    install -m 0755 ${B}/usr/sbin/nvfancontrol ${D}${sbindir}/
    if [ -n "${AVT_MODULE_SKU_RUNTIME}" ]; then
        install -d ${D}${sysconfdir}/nvpower/nvfancontrol
        install -m 0644 ${B}/etc/nvpower/nvfancontrol/${NVFANCONTROL}*.conf ${D}${sysconfdir}/nvpower/nvfancontrol/
    else
        install -D -m 0644 ${B}/etc/nvpower/nvfancontrol/${NVFANCONTROL}.conf ${D}${sysconfdir}/nvfancontrol.conf
    fi
    install -d ${D}${sysconfdir}/init.d
    install -m 0755 ${UNPACKDIR}/nvfancontrol.init ${D}${sysconfdir}/init.d/nvfancontrol
    install -d ${D}${systemd_system_unitdir}
    install -m 0644 ${UNPACKDIR}/nvfancontrol.service ${D}${systemd_system_unitdir}/
}
