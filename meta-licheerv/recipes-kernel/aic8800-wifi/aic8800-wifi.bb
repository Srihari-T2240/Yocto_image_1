# ==============================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : aic8800-wifi.bb
# Description : aic8800 wifi kernel recipe for LicheeRV Nano platform
#
# Authors:
#   1.Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2.Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
#
# ==============================================================================

SUMMARY = "AIC8800 Wireless Driver (Forced SDK Kernel Flow)"
LICENSE = "GPL-2.0-only"
LIC_FILES_CHKSUM = "file://LICENSE;md5=b8ed9895044143d3dc96005438c2f855"

inherit module

SRC_URI = "file://osdrv"
S = "${WORKDIR}/osdrv"
DEPENDS += "virtual/kernel"
ARCH_FORCE  = "riscv"
CROSS_FORCE = "${TARGET_PREFIX}"
KERNEL_DIR = "${STAGING_KERNEL_BUILDDIR}"
do_compile[depends] += "virtual/kernel:do_populate_sysroot"
EXTRA_OEMAKE += 'KCFLAGS=-Wno-error=date-time'

do_compile() {

    export ARCH=${ARCH_FORCE}
    export CROSS_COMPILE=${CROSS_FORCE}

    bbnote "Building AIC8800 wireless driver"

    oe_runmake \
        KERNEL_DIR=${STAGING_KERNEL_BUILDDIR} \
        ARCH=${ARCH_FORCE} \
        CROSS_COMPILE=${CROSS_FORCE} \
        wireless
}
do_install() {

    install -d ${D}${nonarch_base_libdir}/modules/5.10.4-yocto-standard/kernel/drivers/net/wireless/aic8800

    install -m 0644 ${S}/extdrv/wireless/aic8800/aic8800_bsp/aic8800_bsp.ko \
        ${D}${nonarch_base_libdir}/modules/5.10.4-yocto-standard/kernel/drivers/net/wireless/aic8800/

    install -m 0644 ${S}/extdrv/wireless/aic8800/aic8800_fdrv/aic8800_fdrv.ko \
        ${D}${nonarch_base_libdir}/modules/5.10.4-yocto-standard/kernel/drivers/net/wireless/aic8800/
}

FILES:${PN} += "${nonarch_base_libdir}/modules/5.10.4-yocto-standard/kernel/drivers/net/wireless/aic8800/*.ko"

KERNEL_MODULE_AUTOLOAD += "aic8800_bsp aic8800_fdrv"

PROVIDES += " \
    kernel-module-aic8800-wifi \
"

RPROVIDES:${PN} += " \
    kernel-module-aic8800-wifi \
"