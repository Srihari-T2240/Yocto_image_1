# ==============================================================================
# Copyright (c) 2026 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : ultrasonic.bb
# Description : HC-SR04 Ultrasonic Kernel Module recipe for LicheeRV Nano platform
#
# Authors:
#   1.Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2.Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
#
# ==============================================================================
SUMMARY = "HC-SR04 Ultrasonic Kernel Module"
LICENSE = "CLOSED"

FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI = "file://ultrasonic.c"
S = "${WORKDIR}"

do_compile() {
    ${CC} ${CFLAGS} ${LDFLAGS} ultrasonic.c -o ultrasonic
}

do_install() {
    install -d ${D}${bindir}
    install -m 0755 ultrasonic ${D}${bindir}/ultrasonic
}
