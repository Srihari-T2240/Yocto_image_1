# ==============================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : pwm.bb
# Description : pwm kernel recipe for LicheeRV Nano platform
#
# Authors:
#   1.Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2.Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
#
# ==============================================================================
SUMMARY = "PWM  Kernel Module"
LICENSE = "CLOSED"

inherit module
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
DEPENDS += "virtual/kernel"
do_compile[depends] += "virtual/kernel:do_populate_sysroot"
SRC_URI = "file://Makefile file://pwm.c"
S = "${WORKDIR}"

EXTRA_OEMAKE += "KCFLAGS=-Wno-error=date-time"
 
KERNEL_MODULE_AUTOLOAD += "pwm"


RPROVIDES:${PN} += "kernel-module-pwm"
PROVIDES += "kernel-module-pwm"