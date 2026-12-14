# ==============================================================================
# Copyright (c) 2026 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : pwmadvance.bb
# Description : Advanced PWM Kernel Module recipe for LicheeRV Nano platform
#
# Authors:
#   1.Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2.Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
#
# ==============================================================================

SUMMARY = "Advanced PWM Kernel Module"
LICENSE = "CLOSED"

do_configure[noexec] = "1"

DEPENDS += "kmod-native bc-native coreutils-native bison-native flex-native openssl-native perl-native sophgo-host-tools-native linux-licheerv-nano"

FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI = "file://Makefile \
           file://pwmadvance.c"

S = "${WORKDIR}"

ARCH_FORCE  = "riscv"
CROSS_FORCE = "${STAGING_BINDIR_NATIVE}/sophgo-host-tools/bin/riscv64-unknown-linux-gnu-"

KERNEL_DIR = "${STAGING_KERNEL_DIR}"

do_compile() {

    export ARCH=${ARCH_FORCE}
    export CROSS_COMPILE=${CROSS_FORCE}

    bbnote "Building PWMADVANCE Kernel Module"

    oe_runmake \
        KERNEL_DIR=${KERNEL_DIR} \
        ARCH=${ARCH_FORCE} \
        CROSS_COMPILE=${CROSS_FORCE}
}

do_install() {

    install -d ${D}${nonarch_base_libdir}/modules/5.10.4/extra

    install -m 0644 ${S}/pwmadvance.ko \
        ${D}${nonarch_base_libdir}/modules/5.10.4/extra/
}

do_install:append() {

    install -d ${D}${sysconfdir}/modules-load.d

    cat <<EOF > ${D}${sysconfdir}/modules-load.d/pwmadvance.conf
pwmadvance
EOF
}

FILES:${PN} += "${nonarch_base_libdir}/modules/5.10.4/extra"
FILES:${PN} += "${nonarch_base_libdir}/modules/5.10.4/extra/pwmadvance.ko"

PROVIDES += "kernel-module-pwmadvance"
RPROVIDES:${PN} += "kernel-module-pwmadvance"
