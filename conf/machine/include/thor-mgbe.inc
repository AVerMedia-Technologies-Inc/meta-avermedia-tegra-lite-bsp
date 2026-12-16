# QSFP MGBE link speed of the D331 and D333, set as AVT_MGBE_SPEED by build.sh
# through the kas local_conf_header or by hand in local.conf: "10G" (the default)
# or "25G". The machine conf lists its MGBE ports in AVT_MGBE_PORTS before
# requiring this file. Both link partners must use the same speed.
#
# The speed is set by ODMDATA, which overrides the uphy node of the BPMP DTB:
#   10G: uphy1-config-7 + mgbeN-speed-2
#   25G: uphy1-config-8 + mgbeN-speed-3
def avt_mgbe_odmdata(d):
    configs = {'10G': ('7', '2'), '25G': ('8', '3')}
    speed = d.getVar('AVT_MGBE_SPEED') or '10G'
    if speed not in configs:
        bb.fatal('Unknown AVT_MGBE_SPEED %s for machine %s, use 10G or 25G' % (speed, d.getVar('MACHINE')))
    uphy1, mgbe = configs[speed]
    ports = ','.join('mgbe%s-speed-%s' % (p, mgbe) for p in d.getVar('AVT_MGBE_PORTS').split())
    return 'uphy0-config-6,pcie@3_status=okay,uphy1-config-%s,%s' % (uphy1, ports)

TEGRA_FLASHVAR_ODMDATA ?= "${@avt_mgbe_odmdata(d)}"
