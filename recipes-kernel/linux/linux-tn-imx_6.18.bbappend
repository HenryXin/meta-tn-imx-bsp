FILESEXTRAPATHS:prepend := "${THISDIR}/file:"

SRC_URI:append:rescue = " \
       file://logo.ppm \
       file://rescue-fragment.cfg \
       "

SRC_URI:append:pico-imx7 = " file://0001-arm-dts-pico-imx7-add-m4-uart6-variant.patch"

do_kernel_localversion:append:rescue () {
    cp ${UNPACKDIR}/logo.ppm ${S}/drivers/video/logo/logo_linux_clut224.ppm
}
