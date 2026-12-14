# ==============================================================================
# Copyright (c) 2026 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : uart-api.bb
# Description : UART middleware recipe for LicheeRV Nano platform
#
# Authors:
#   1.Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2.Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
#
# ==============================================================================
SUMMARY = "UART middleware API"
DESCRIPTION = "Simple UART sysfs middleware library"
LICENSE = "CLOSED"

SRC_URI = "file://uart-api.c file://uart-api.h"

S = "${WORKDIR}"

do_compile() {
    ${CC} ${CFLAGS} -fPIC -c uart-api.c
    ${CC} ${LDFLAGS} -shared -Wl,-soname,libuartapi.so.1 -o libuartapi.so.1.0 uart-api.o
}

do_install() {
    install -d ${D}${libdir}
    install -m 0755 libuartapi.so.1.0 ${D}${libdir}/
    ln -sf libuartapi.so.1.0 ${D}${libdir}/libuartapi.so.1
    ln -sf libuartapi.so.1 ${D}${libdir}/libuartapi.so

    install -d ${D}${includedir}
    install -m 0644 uart-api.h ${D}${includedir}/uart-api.h
}
 