# =====================================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : usb-gadget-bringup.bb
# Description : USB gadget and usb0 network bring-up configuration for LicheeRV Nano
#
# Authors:
#   1. Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2. Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
# 
# =====================================================================================
SUMMARY = "Vendor USB gadget bringup"
LICENSE = "CLOSED"

SRC_URI = "\
    file://S20netmgr \
    file://wpa_supplicant.conf \
"

RDEPENDS:${PN} = "busybox-udhcpd iproute2"

do_install() {

    install -d ${D}${sysconfdir}/rcS.d

    install -m 0755 ${WORKDIR}/S20netmgr ${D}${sysconfdir}/rcS.d/S20netmgr

    install -d ${D}${sysconfdir}/
    install -m 0755 ${WORKDIR}/wpa_supplicant.conf ${D}${sysconfdir}/wpa_supplicant.conf
    
}




