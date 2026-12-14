# ==============================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : aic8800-wifi-firmware.bb
# Description : aic8800 wifi firmware kernel recipe for LicheeRV Nano platform
#
# Authors:
#   1.Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2.Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
#
# ==============================================================================


SUMMARY = "AIC8800 WiFi/BT Firmware"
DESCRIPTION = "Firmware blobs for AIC8800 wireless chipset"
LICENSE = "CLOSED"

SRC_URI = "file://firmware"
S = "${WORKDIR}"
RPROVIDES:${PN} += "aic8800-wifi-firmware"
DEPENDS += "linux-licheerv-nano"

do_install() {

    install -d ${D}${nonarch_libdir}/firmware
    cp -r ${WORKDIR}/firmware/* ${D}${nonarch_libdir}/firmware/
    
    install -d ${D}${base_libdir}/firmware 
    cp -r ${WORKDIR}/firmware/regulatory* ${D}${base_libdir}/firmware/
}

FILES:${PN} += "${base_libdir}/firmware"
FILES:${PN} += "${nonarch_libdir}/firmware"
