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
# ==============================================================================

SUMMARY = "User space application for I2C communication"
DESCRIPTION = "Sends and receives message from I2C slave"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "file://i2c_app.c file://font5x8.h"

S = "${WORKDIR}"

do_compile() {
    ${CC} ${CFLAGS} ${LDFLAGS} i2c_app.c -o i2c_app
}

do_install() {
    install -d ${D}${bindir}
    install -m 0755 i2c_app ${D}${bindir}/i2c_app
}
