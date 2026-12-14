# ==============================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
#  File Name   : rpm-counter.bb
# Description : GPIO and encoder-based RPM measurement application for LicheeRV Nano
#
# Authors:
#   1.Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2.Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
#
# ==============================================================================

SUMMARY = "GPIO and Encoder RPM Control Application for LicheeRV Nano"
DESCRIPTION = "Userspace GPIO control and encoder-based RPM measurement application"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "file://rpm_counter.c"

S = "${WORKDIR}"

# Optional: remove debug symbols (smaller binary)
INSANE_SKIP:${PN} += "ldflags"

do_compile() {
    ${CC} ${CFLAGS} ${LDFLAGS} rpm_counter.c -o rpm_counter
}

do_install() {
    install -d ${D}${bindir}
    install -m 0755 rpm_counter ${D}${bindir}/rpm_counter
}
