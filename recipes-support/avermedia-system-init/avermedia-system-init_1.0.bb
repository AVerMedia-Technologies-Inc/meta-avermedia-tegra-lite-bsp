SUMMARY = "AVerMedia system initialization configuration and tools"
DESCRIPTION = "Deploys AVerMedia specific tools, services, and configs to rootfs."
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

RDEPENDS:${PN} += " \
    bash \
    iproute2 \
"
inherit systemd

SRC_URI = " \
    file://rootfs/etc/avt_tegra_release \
    file://rootfs/usr/lib/systemd/system/avt_audio.service \
    file://rootfs/usr/sbin/Alc5616.sh \
    file://rootfs/usr/lib/systemd/system/mgbe-init.service \
    file://rootfs/usr/sbin/mgbe-init.sh \
    file://rootfs/etc/modprobe.d/avt-bt-blacklist-rtk-btusb.conf \
    file://rootfs/etc/udev/rules.d/99-avt-d331-rtc-nowakeup.rules \
    file://rootfs/usr/lib/systemd/system/systemd-networkd-wait-online.service.d/10-avt-any-link.conf \
"

UNPACKDIR = "${WORKDIR}/sources"
S = "${UNPACKDIR}"

SYSTEMD_SERVICE:${PN} = ""
SYSTEMD_SERVICE:${PN} += "${@bb.utils.contains('AVER_PROJECT_MODE', 'enable-audio', 'avt_audio.service', '', d)}"
SYSTEMD_SERVICE:${PN} += "${@bb.utils.contains('AVER_PROJECT_MODE', 'enable-mgbe', 'mgbe-init.service', '', d)}"

AVT_CARRIER_BOARD ??= ""
CARRIER_NAME = "${AVT_CARRIER_BOARD}"

# The Lite BSP reports e.g. AVERMEDIA_YOCTO_LITE-R<version>. The Full BSP layer sets AVT_TIER to "full".
AVT_TIER ??= "lite"

# The package carries the carrier board configuration of the machine.
PACKAGE_ARCH = "${MACHINE_ARCH}"

RF_SRC = "${UNPACKDIR}/rootfs"

do_install() {
    install -d ${D}${sysconfdir}                      # /etc

    echo "CARRIER_BOARD_NAME=${CARRIER_NAME}" > ${D}${sysconfdir}/avt_carrier_board.conf

    install -m 0644 ${RF_SRC}/etc/avt_tegra_release ${D}${sysconfdir}/
    if [ "${AVT_TIER}" = "lite" ]; then
        if ! grep -q '_LITE' ${D}${sysconfdir}/avt_tegra_release; then
            sed -i -E '1s/^([^[:space:]-]+)(-R[0-9])/\1_LITE\2/' ${D}${sysconfdir}/avt_tegra_release
        fi
    fi
    # An image with the PREEMPT_RT kernel reports e.g. AVERMEDIA_YOCTO_RT-R<version>
    if ${@'true' if (d.getVar('PREFERRED_PROVIDER_virtual/kernel') or '').endswith('-rt') else 'false'}; then
        if ! grep -q '_RT-' ${D}${sysconfdir}/avt_tegra_release; then
            sed -i -E '1s/^([^[:space:]-]+)(-R[0-9])/\1_RT\2/' ${D}${sysconfdir}/avt_tegra_release
        fi
    fi

    install -d ${D}${sysconfdir}/modprobe.d
    install -m 0644 ${RF_SRC}/etc/modprobe.d/avt-bt-blacklist-rtk-btusb.conf ${D}${sysconfdir}/modprobe.d/

    install -d ${D}${systemd_system_unitdir}/systemd-networkd-wait-online.service.d
    install -m 0644 ${RF_SRC}/usr/lib/systemd/system/systemd-networkd-wait-online.service.d/10-avt-any-link.conf \
        ${D}${systemd_system_unitdir}/systemd-networkd-wait-online.service.d/

    if ${@bb.utils.contains('AVER_PROJECT_MODE', 'enable-audio', 'true', 'false', d)}; then
        install -d ${D}${systemd_system_unitdir} ${D}${sbindir}
        install -m 0644 ${RF_SRC}/usr/lib/systemd/system/avt_audio.service ${D}${systemd_system_unitdir}/
        install -m 0755 ${RF_SRC}/usr/sbin/Alc5616.sh ${D}${sbindir}/
    fi
    if ${@bb.utils.contains('AVER_PROJECT_MODE', 'enable-mgbe', 'true', 'false', d)}; then
        install -d ${D}${systemd_system_unitdir} ${D}${sbindir}
        install -m 0644 ${RF_SRC}/usr/lib/systemd/system/mgbe-init.service ${D}${systemd_system_unitdir}/
        install -m 0755 ${RF_SRC}/usr/sbin/mgbe-init.sh ${D}${sbindir}/
    fi
    if ${@bb.utils.contains('AVER_PROJECT_MODE', 'enable-rtc-nowakeup', 'true', 'false', d)}; then
        install -d ${D}${sysconfdir}/udev/rules.d
        install -m 0644 ${RF_SRC}/etc/udev/rules.d/99-avt-d331-rtc-nowakeup.rules ${D}${sysconfdir}/udev/rules.d/
    fi
}

FILES:${PN} += " \
    ${sysconfdir}/*  \
    ${systemd_system_unitdir}/* \
    ${sbindir}/* \
"

RDEPENDS:${PN} += "systemd udev"
