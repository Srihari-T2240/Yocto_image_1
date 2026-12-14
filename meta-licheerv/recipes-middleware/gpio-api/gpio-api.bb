# ==============================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : gpio-api.bb
# Description : gpio-api middleware recipe for LicheeRV Nano platform
#
# Authors:
#   1.Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2.Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
#
# ==============================================================================
SUMMARY = "GPIO middleware API"
DESCRIPTION = "Simple GPIO sysfs middleware library"
LICENSE = "CLOSED"

SRC_URI = "file://gpio-api.c file://gpio-api.h"
 
S = "${WORKDIR}"
 
do_compile() {

    ${CC} ${CFLAGS} -fPIC -c gpio-api.c
    ${CC} ${LDFLAGS} -shared -Wl,-soname,libgpioapi.so.1 -o libgpioapi.so.1.0 gpio-api.o

}
 
do_install() {

    install -d ${D}${libdir}
    install -m 0755 libgpioapi.so.1.0 ${D}${libdir}/
 
    ln -sf libgpioapi.so.1.0 ${D}${libdir}/libgpioapi.so.1
    ln -sf libgpioapi.so.1 ${D}${libdir}/libgpioapi.so
 
    install -d ${D}${includedir}
    install -m 0644 gpio-api.h ${D}${includedir}/gpio_api.h

}
 