# ==============================================================================
# Copyright (c) 2026 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
#  File Name   : wdt-autostart.bb
# Description : Production Watchdog Auto-Start Service for LicheeRV Nano
#
# Authors:
#   1. Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2. Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
#
# ==============================================================================

SUMMARY = "Production Watchdog Auto-Start Script for BusyBox"
DESCRIPTION = "Auto-start script for Synopsys DesignWare Watchdog device without systemd"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "file://wdt_autostart.c \
           file://wdt-autostart.sh \
"

S = "${WORKDIR}"

do_compile() {
    ${CC} ${CFLAGS} ${LDFLAGS} wdt_autostart.c -o wdt_autostart
}

do_install() {
    # Install the binary
    install -d ${D}${bindir}
    install -m 0755 wdt_autostart ${D}${bindir}/wdt_autostart

    # Install the init script
    install -d ${D}${sysconfdir}/init.d
    install -m 0755 wdt-autostart.sh ${D}${sysconfdir}/init.d/wdt-autostart

    # Optionally create a symlink for auto-start in rcS
    install -d ${D}${sysconfdir}/rcS.d
    ln -s ../init.d/wdt-autostart ${D}${sysconfdir}/rcS.d/S99wdt-autostart
}