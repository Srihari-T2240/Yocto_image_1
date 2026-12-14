# ==============================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : base-files.bb
# Description : base-files recipe for LicheeRV Nano platform
#
# Authors:
#   1.Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2.Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
#   3.Santhosh Suresh <santhosh.suresh@tessolve.com>
# ==============================================================================
#FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
 
#SRC_URI += "file://issue"
 
#do_install:append() {
#    install -m 0644 ${WORKDIR}/issue ${D}${sysconfdir}/issue
#}
 
do_install[nostamp] = "1"
 
do_install:append() {
 
    install -d ${D}${sysconfdir}
 
    BUILD_TIME="${@time.strftime('%A, %d %B %Y %H:%M:%S', time.localtime())}"
 
    printf "\033[1;34m=============================================\033[0m\n" > ${D}${sysconfdir}/issue
    printf "\033[1;32m        TESSOLVE SEMICONDUCTORS PVT LTD       \033[0m\n" >> ${D}${sysconfdir}/issue
    printf "\033[1;36m      Tessolve OS  LicheeRV Nano Platform    \033[0m\n" >> ${D}${sysconfdir}/issue
    printf "\033[1;33m         OpenEmbedded Embedded Linux         \033[0m\n" >> ${D}${sysconfdir}/issue
    printf "\033[1;34m=============================================\033[0m\n" >> ${D}${sysconfdir}/issue
 
    printf "\nKernel: \\r\n" >> ${D}${sysconfdir}/issue
    printf "Machine: \\l\n" >> ${D}${sysconfdir}/issue
    printf "Build Date: %s\n" "${BUILD_TIME}" >> ${D}${sysconfdir}/issue
}