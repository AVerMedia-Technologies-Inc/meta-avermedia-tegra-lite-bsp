# A machine listing more than one KERNEL_DEVICETREE accepts several module SKUs,
# so the SKU is only known once the board boots and reports its device-tree
# compatible string. Install every config matching the ${NVPMODEL} prefix and let
# nvpower.sh symlink /etc/nvpmodel.conf to the right one on first boot. A machine
# pinned to a single device tree keeps the upstream single-config layout.
# Kept in sync with the tegra-nvfancontrol and tegra-nvpower bbappends.
AVT_MODULE_SKU_RUNTIME = ""

python () {
    if len((d.getVar('KERNEL_DEVICETREE') or "").split()) > 1:
        d.setVar('AVT_MODULE_SKU_RUNTIME', '1')
}

do_install:avermedia() {
    install -d ${D}${sbindir}
    install -m 0755 ${B}/usr/sbin/nvpmodel ${D}${sbindir}/
    if [ -n "${AVT_MODULE_SKU_RUNTIME}" ]; then
        install -d ${D}${sysconfdir}/nvpmodel
        install -m 0644 ${B}/etc/nvpmodel/${NVPMODEL}*.conf ${D}${sysconfdir}/nvpmodel/
        # NVPMODEL_CONFIG_DEFAULT applies to the single /etc/nvpmodel.conf that the
        # other branch installs; here that file is a boot-time symlink.
    else
        install -D -m 0644 ${B}/etc/nvpmodel/${NVPMODEL}.conf ${D}${sysconfdir}/nvpmodel.conf
        if [ -n "${NVPMODEL_CONFIG_DEFAULT}" ]; then
            sed -i -e "s/PM_CONFIG DEFAULT=[0-9]\+/PM_CONFIG DEFAULT=${NVPMODEL_CONFIG_DEFAULT}/" ${D}${sysconfdir}/nvpmodel.conf
        fi
    fi
}
