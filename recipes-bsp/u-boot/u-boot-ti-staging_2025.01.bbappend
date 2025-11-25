COMPATIBLE_MACHINE:ti-am6xx = "ti-am6xx"
COMPATIBLE_MACHINE:ti-am62ax-k3r5 = "ti-am62ax-k3r5"
SPL_BINARY:ti-am6xx = "tispl.bin"
PACKAGECONFIG:append:ti-am6xx = " atf optee dm"
FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"
SYSFW_SUFFIX:ti-am62ax-k3r5 = "${@bb.utils.contains("MACHINE_FEATURES", "secure-boot", "hs", "hs-fs", d)}"
SRC_URI:append:ti-am62ax-k3r5 = " \
    file://0001-arm-dts-k3-binman-create-a-symlink-file-pointing-to-.patch \
    file://reduce-spl-size.cfg \
"

# Apply MMC Schmitt trigger fix only for secure boot
SRC_URI:append:ti-am6xx = "${@bb.utils.contains('MACHINE_FEATURES', 'secure-boot', ' file://0002-arm-dts-k3-am62a-disable-schmitt-trigger-for-mmc.patch', '', d)}"
