# ==============================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : mpu6050.bb
# DESCRIPTION = "MPU6050 driver"
#
# Authors:
#   1.Santhosh Suresh <santhosh.suresh@tessolve.com>
#   2.Dineshkumar Balamurugan <dineshkumar.balamurugran@tessolve.com>
#
# ==============================================================================
SUMMARY = "MPU6050 Kernel Module"
LICENSE = "CLOSED"

inherit module

FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
DEPENDS += "virtual/kernel"
do_compile[depends] += "virtual/kernel:do_populate_sysroot"

SRC_URI = " \
    file://Makefile \
    file://mpu6050.c \
"

S = "${WORKDIR}"

EXTRA_OEMAKE += "KCFLAGS=-Wno-error=date-time"

KERNEL_MODULE_AUTOLOAD += "mpu6050"

RPROVIDES:${PN} += "kernel-module-mpu6050"
PROVIDES += "kernel-module-mpu6050"