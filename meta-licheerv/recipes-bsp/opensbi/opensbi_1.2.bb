# ==============================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : opensbi.bb
# Description : openSBI recipe for LicheeRV Nano platform
#
# Authors:
#   1.Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
# ==============================================================================

SUMMARY = "OpenSBI with U-Boot payload for LicheeRV Nano"
DESCRIPTION = "OpenSBI firmware with embedded U-Boot and DTB for SG2002 LicheeRV Nano"
HOMEPAGE = "https://github.com/riscv-software-src/opensbi"
SECTION = "bootloader"

LICENSE = "BSD-2-Clause"
LIC_FILES_CHKSUM = "file://COPYING.BSD;md5=42dd9555eb177f35150cf9aa240b61e5"

inherit deploy

SRC_URI = "git://github.com/srihari-balamurugan/Licheervnano-opensbi.git;protocol=https;branch=main"
SRCREV = "2f23ccf58d822b9a3425c270343bc8e94ed00705"

#SRC_URI = "git://github.com/riscv-software-src/opensbi.git;protocol=https;branch=release-1.8.x"
#SRCREV = "74434f255873d74e56cc50aa762d1caf24c099f8"
S = "${WORKDIR}/git"

COMPATIBLE_MACHINE = "licheerv-nano"
DEPENDS = "u-boot-licheerv-nano"
do_compile[depends] += "u-boot-licheerv-nano:do_deploy"

EXTRA_OEMAKE = "\
    PLATFORM=generic \
    PLATFORM_RISCV_SBI_SUSPEND=n \
    FW_PIC=n \
    FW_PAYLOAD_PATH=${DEPLOY_DIR_IMAGE}/u-boot-raw.bin \
    FW_FDT_PATH=${DEPLOY_DIR_IMAGE}/sg2002_licheervnano_sd.dtb \
    FW_DYNAMIC=y \
"

do_compile() {
    oe_runmake ${EXTRA_OEMAKE} clean
    oe_runmake ${EXTRA_OEMAKE}
}

do_deploy() {
    install -d ${DEPLOYDIR}
    install -m 0644 \
        ${S}/build/platform/generic/firmware/fw_payload.bin \
        ${DEPLOYDIR}/opensbi-fw_payload-${MACHINE}.bin
    install -m 0644 \
        ${S}/build/platform/generic/firmware/fw_dynamic.bin \
        ${DEPLOYDIR}/opensbi-fw_dynamic-${MACHINE}.bin
}

addtask deploy after do_compile before do_build
