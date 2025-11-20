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
