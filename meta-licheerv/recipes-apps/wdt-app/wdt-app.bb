# ==============================================================================
# Copyright (c) 2026 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
#  File Name   : wdt-app.bb
# Description : Userspace Watchdog Keepalive Application for LicheeRV Nano
#
# Authors:
#   1. Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2. Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
#
# ==============================================================================

SUMMARY = "Userspace Watchdog Keepalive Application for LicheeRV Nano"
DESCRIPTION = "Userspace application to periodically ping the Synopsys DesignWare Watchdog device"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "file://wdt_app.c"

S = "${WORKDIR}"

# Optional: remove debug symbols (smaller binary)
INSANE_SKIP:${PN} += "ldflags"

do_compile() {
    ${CC} ${CFLAGS} ${LDFLAGS} wdt_app.c -o wdt_app
}

do_install() {
    install -d ${D}${bindir}
    install -m 0755 wdt_app ${D}${bindir}/wdt_app
}