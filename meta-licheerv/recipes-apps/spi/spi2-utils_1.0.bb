# ==============================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : i2c_app.bb
# DESCRIPTION = "Sends and receives message from I2C slave"
#
# Authors:
#   1.Santhosh Suresh <santhosh.suresh@tessolve.com>
#   2.Dineshkumar Balamurugan <dineshkumar.balamurugran@tessolve.com>
#
# ==============================================================================

SUMMARY = "SPI2 Utilities for LicheeRV Nano"
DESCRIPTION = "SPI2 hardware pinmux configuration and SPI test utility"
LICENSE = "CLOSED"

SRC_URI = "file://spi2_pinmux.c \
           file://spidev_test.c"

S = "${WORKDIR}"

do_compile() {
    ${CC} ${CFLAGS} ${LDFLAGS} spi2_pinmux.c -o spi2_pinmux
    ${CC} ${CFLAGS} ${LDFLAGS} spidev_test.c -o spidev_test
}

do_install() {
    install -d ${D}${bindir}
    install -m 0755 spi2_pinmux ${D}${bindir}
    install -m 0755 spidev_test ${D}${bindir}
}