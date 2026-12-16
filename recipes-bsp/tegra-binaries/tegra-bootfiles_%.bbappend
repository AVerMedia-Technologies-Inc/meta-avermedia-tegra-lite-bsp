# Hack: As the fetch task is disabled for this recipe, we have to directly access the files.
CUSTOM_DTSI_ROOT_DIR = "${META_AVERMEDIA_TEGRA_LITE_BSP_DIR}/settings"
AVT_TEGRA_BINARIES_DIR = "${META_AVERMEDIA_TEGRA_LITE_BSP_DIR}/recipes-bsp/tegra-binaries"

# Left empty for machines outside the AVerMedia board list; do_install skips them.
PROJECT_DTSI_DIR_GPIO = ""
PROJECT_DTSI_DIR_PINMUX = ""

# Directory of the carrier board BPMP DTBs that do_install copies.
AVT_BPMP_DTB_DIR ?= "${CUSTOM_DTSI_ROOT_DIR}/${AVT_CARRIER_BOARD}/patch/bootloader/generic"

python () {
    proj_name = d.getVar('AVT_CARRIER_BOARD')
    if not proj_name:
        return

    suffix = "" if proj_name in ("D331", "D333") else "/generic/BCT"

    gpio_dir = f'{proj_name}/patch/bootloader'
    pinmux_dir = f'{proj_name}/patch/bootloader{suffix}'
    d.setVar('PROJECT_DTSI_DIR_GPIO', gpio_dir)
    d.setVar('PROJECT_DTSI_DIR_PINMUX', pinmux_dir)

    # The files are read straight from the layer instead of SRC_URI, so list them
    # here to keep them in the task signature.
    root = d.getVar('CUSTOM_DTSI_ROOT_DIR')
    for board_dir in sorted({gpio_dir, pinmux_dir}):
        d.appendVarFlag('do_install', 'file-checksums', f' {root}/{board_dir}:True')
    d.appendVarFlag('do_install', 'file-checksums', f' {d.getVar("AVT_TEGRA_BINARIES_DIR")}/tegraflash:True')
}

do_install:append:avermedia() {
    echo "Installing board configurations for ${MACHINE}..."
    if [ -n "${PROJECT_DTSI_DIR_GPIO}" ] && [ -d "${CUSTOM_DTSI_ROOT_DIR}/${PROJECT_DTSI_DIR_GPIO}" ]; then
        echo "Installing GPIO files from: ${PROJECT_DTSI_DIR_GPIO}"
        for file in ${CUSTOM_DTSI_ROOT_DIR}/${PROJECT_DTSI_DIR_GPIO}/*; do
            if [ -f "$file" ]; then
                install -m 0644 "$file" ${D}${datadir}/tegraflash/
            fi
        done
    fi
    if [ -n "${PROJECT_DTSI_DIR_PINMUX}" ] && [ -d "${CUSTOM_DTSI_ROOT_DIR}/${PROJECT_DTSI_DIR_PINMUX}" ] && \
       [ "${PROJECT_DTSI_DIR_PINMUX}" != "${PROJECT_DTSI_DIR_GPIO}" ]; then
        echo "Installing PINMUX files from: ${PROJECT_DTSI_DIR_PINMUX}"
        install -m 0644 ${CUSTOM_DTSI_ROOT_DIR}/${PROJECT_DTSI_DIR_PINMUX}/* ${D}${datadir}/tegraflash/
    fi

    case "${AVT_CARRIER_BOARD}" in
    D317+ETH)
        echo "Installing MGBE1 BPMP DTBs for D317+ETH from ${AVT_BPMP_DTB_DIR}..."
        install -m 0644 ${AVT_BPMP_DTB_DIR}/tegra234-bpmp-3701-*-3737-0000_mgbe1.dtb ${D}${datadir}/tegraflash/
        ;;
    D331|D333)
        echo "Installing BPMP DTBs for ${AVT_CARRIER_BOARD} from ${AVT_BPMP_DTB_DIR}..."
        install -m 0644 ${AVT_BPMP_DTB_DIR}/tegra264-bpmp-3834-*-4071-xxxx-*.dtb ${D}${datadir}/tegraflash/
        ;;
    esac

    case "${SOC_FAMILY}" in
        tegra264)
            # GPIO_F_SCR_03..06 are relaxed so the Linux gpio driver stops
            # reporting spurious interrupts and flooding the log.
            echo "Installing AVerMedia firewall config override..."
            install -m 0644 ${AVT_TEGRA_BINARIES_DIR}/tegraflash/tegra264-firewall-config-base.dtsi ${D}${datadir}/tegraflash/
            # NVIDIA PCN213781 (T5000) and PCN214321 (T4000) SDRAM configurations.
            echo "Installing AVerMedia SDRAM config override..."
            install -m 0644 ${AVT_TEGRA_BINARIES_DIR}/tegraflash/tegra264-p3834-0000-rc02.dtsi ${D}${datadir}/tegraflash/
            install -m 0644 ${AVT_TEGRA_BINARIES_DIR}/tegraflash/tegra264-p3834-0008-rc12-alt-ecc.dtsi ${D}${datadir}/tegraflash/
            ;;
    esac
}
