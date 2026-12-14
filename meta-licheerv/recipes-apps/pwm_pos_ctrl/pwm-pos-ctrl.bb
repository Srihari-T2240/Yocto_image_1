# =======================================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : pwm-pos-ctrl .bb
# Description : PWM position control application using PWM servo motor for LicheeRV Nano
#
# Authors:
#   1. Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2. Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
# =======================================================================================

SUMMARY = "PWM position control application using PWM servo motor"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "file://pwm_pos_ctrl.c"

S = "${WORKDIR}"

do_compile() {
    ${CC} ${CFLAGS} ${LDFLAGS} pwm_pos_ctrl.c -o pwm_pos_ctrl
}

do_install() {
    install -d ${D}${bindir}
    install -m 0755 pwm_pos_ctrl ${D}${bindir}/pwm_pos_ctrl
}
