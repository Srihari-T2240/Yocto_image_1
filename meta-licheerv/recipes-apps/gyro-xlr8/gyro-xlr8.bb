# ==============================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : gyro-xlr8.bb
# DESCRIPTION = "Reads from mpu6050 Driver and prints in userspace"
#
# Authors:
#   1.Santhosh Suresh <santhosh.suresh@tessolve.com>
#   2.Dineshkumar Balamurugan <dineshkumar.balamurugran@tessolve.com>
# ==============================================================================

SUMMARY = "User space application for mpu6050 communication"
DESCRIPTION = "Reads MPU6050 values from sysfs"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "file://gyro-xlr8.c"

S = "${WORKDIR}"

do_compile() {
    ${CC} ${CFLAGS} gyro-xlr8.c -o gyro-xlr8 ${LDFLAGS} -lm
}

do_install() {
    install -d ${D}${bindir}
    install -m 0755 gyro-xlr8 ${D}${bindir}/gyro-xlr8
}