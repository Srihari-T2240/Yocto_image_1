# =====================================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : motion-scheduler.bb
# Description : Time-based servo motion scheduler with encoder feedback
#
# Authors:
#   1. Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2. Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
# =====================================================================================

SUMMARY = "Servo Motion Scheduler Engine"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "file://motion_scheduler.c"

S = "${WORKDIR}"

do_compile() {
    ${CC} ${CFLAGS} motion_scheduler.c -o motion_scheduler -lm -lrt
}
do_install() {
    install -d ${D}${bindir}
    install -m 0755 motion_scheduler ${D}${bindir}/motion_scheduler
}