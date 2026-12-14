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
    file://S08usbdev \
    file://S10gadget_nic \
    file://S41route \
    file://udhcpd.conf \
"

RDEPENDS:${PN} = "busybox-udhcpd iproute2"

do_install() {

    install -d ${D}${sysconfdir}/rcS.d

    install -m 0755 ${WORKDIR}/S08usbdev \
        ${D}${sysconfdir}/rcS.d/S08usbdev

    install -m 0755 ${WORKDIR}/S10gadget_nic \
        ${D}${sysconfdir}/rcS.d/S10gadget_nic

    install -m 0755 ${WORKDIR}/S41route \
        ${D}${sysconfdir}/rcS.d/S41route

    install -d ${D}${sysconfdir}

    install -m 0644 ${WORKDIR}/udhcpd.conf ${D}${sysconfdir}/udhcpd.conf

    install -d ${D}/var/lib/misc
    touch ${D}/var/lib/misc/udhcpd.usb0.leases
    
}




