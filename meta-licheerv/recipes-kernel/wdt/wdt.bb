# ==============================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : wdt.bb
# Description : saradc kernel recipe for LicheeRV Nano platform
#
# Authors:
#   1.Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2.Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
#
# ==============================================================================
SUMMARY = "WDT Kernel Module"
LICENSE = "CLOSED"
 
inherit module
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
 
SRC_URI = "file://Makefile file://wdt.c"
S = "${WORKDIR}"


EXTRA_OEMAKE += "KCFLAGS=-Wno-error=date-time"

KERNEL_MODULE_AUTOLOAD += "wdt"

PROVIDES += "kernel-module-wdt"
RPROVIDES:${PN} += "kernel-module-wdt"