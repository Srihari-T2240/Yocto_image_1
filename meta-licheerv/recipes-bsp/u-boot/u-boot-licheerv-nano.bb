# =====================================================================================
# Copyright (c) 2025 Tessolve. All rights reserved.
#
# This software is confidential and proprietary to Tessolve.
# Unauthorized use, reproduction, distribution, or disclosure
# of this software outside the company premises is strictly
# prohibited without prior written consent.
#
# No part of this software may be copied, modified, or
# distributed for any purpose other than as expressly
# permitted by Tessolve.
#
# File Name        : u-boot-licheerv-nano.bb
# File Description : U-boot recipe for LicheeRV Nano platform
#
# =====================================================================================
#
# ======================== Revision History ===========================================
# Date        | Author(s)         | Description
# ------------|-------------------|----------------------------------------------------
# 23-Dec-2025 | Santhosh G(12927) | Added layer validation and error handling
# 23-Jan-2026 | Sivakumar K(T1895)| Added the U-Boot Source from vendor 
# 12-Feb-2026 | Santhosh S(T1896) | Created device node for SPI_CAN (MCP2515)
# 27-Feb-2026 | Dineshkumar BA(T1899)| Modified the Interrupt cells (MCP2515)
# =====================================================================================

SUMMARY = "U-Boot for Lichee RV Nano"
DESCRIPTION = "U-Boot master branch for Lichee RV Nano"
SECTION = "bootloader"
LICENSE = "GPL-2.0-or-later"

require recipes-bsp/u-boot/u-boot-common.inc
require recipes-bsp/u-boot/u-boot.inc

inherit uboot-extlinux-config

COMPATIBLE_MACHINE = "(licheerv-nano)"
PV = "2025.12"
PR = "r1"


SRC_URI = "git://github.com/srihari-balamurugan/Licheervnano-uboot.git;protocol=https;branch=main \
           file://multi.its \
           file://ddr_param.bin \
           file://cvirtos.bin \
           file://cv181x.bin \
           file://boot.txt \
           file://env.txt \
           file://disable-float.cfg \
           file://fiptool \
"

FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI += " \
    file://0001-sg2002-add-MCP2515-CAN-support-on-SPI2-with-IRQ-fix.patch \
    file://0002-add-mpu6050-i2c.patch \
"


SRCREV = "354c6b57a436344f43cccd69028e8583f6103715"
S = "${WORKDIR}/git"
LIC_FILES_CHKSUM = "file://Licenses/README;md5=5a7450c57ffe5ae63fd732446b988025"

UBOOT_CONFIG_FRAGMENTS += "disable-float.cfg"
DEPENDS:append = " u-boot-tools-native"

do_configure:append() {
    DTS_FILE=${S}/arch/riscv/dts/sg2002_licheervnano_sd.dts

    if [ -f $DTS_FILE ]; then
        echo "Updating WiFi SDIO max-frequency to 50MHz"
        sed -i 's/max-frequency = <25000000>/max-frequency = <50000000>/g' $DTS_FILE
    fi
}

do_deploy:append() {

    # Deploy u-boot-raw.bin
    install -d ${DEPLOYDIR}
    install -m 0644 ${B}/u-boot.bin ${DEPLOYDIR}/u-boot-raw.bin
    
    # Deploy the DTB file
    install -m 0644 ${B}/arch/riscv/dts/_.dtb ${DEPLOYDIR}/sg2002_licheervnano_sd.dtb
    
    # Also deploy the regular u-boot.bin
    install -m 0644 ${B}/u-boot.bin ${DEPLOYDIR}/u-boot-${MACHINE}.bin
    bbnote "Deployed U-Boot master for ${MACHINE}"

    # Deploy ITS file for licheerv-nano machine
    if [ "${MACHINE}" = "licheerv-nano" ]; then
        # Check both possible locations
        FILES_TO_DEPLOY="multi.its ddr_param.bin cvirtos.bin fiptool cv181x.bin"

        for file in $FILES_TO_DEPLOY; do
             if [ -f "${WORKDIR}/${file}" ]; then
                 install -D -m 644 "${WORKDIR}/${file}" "${DEPLOYDIR}/${file}"
                bbnote "Deployed ${file} for ITB creation"
             else
                bbwarn "Could not find ${file} in ${WORKDIR}"
            fi
        done

         #Initramrootfs for Licheerv Nano
        if [ -f "${THISDIR}/files/boot.cpio.gz" ]; then
            install -D -m 644 "${THISDIR}/files/boot.cpio.gz" "${DEPLOYDIR}/boot.cpio.gz"
            bbnote "Deployed boot.cpio.gz for ITB creation"
        else
            bbwarn "Could not find boot.cpio.gz in ${THISDIR}/files"
        fi   
    fi

    # Deploy tools directory if it exists - check both locations
    if [ -d "${WORKDIR}/build/tools" ]; then
        mkdir -p ${DEPLOYDIR}/tools
        cp -r ${WORKDIR}/build/tools/* ${DEPLOYDIR}/tools/
        chmod -R 755 ${DEPLOYDIR}/tools
        bbnote "Deployed u-boot tools from WORKDIR/build/tools"
    elif [ -d "${B}/tools" ]; then
        mkdir -p ${DEPLOYDIR}/tools
        cp -r ${B}/tools/* ${DEPLOYDIR}/tools/
        chmod -R 755 ${DEPLOYDIR}/tools
        bbnote "Deployed u-boot tools from B/tools"
    else
        bbwarn "Tools directory not found in either WORKDIR/build/tools or B/tools"
    fi

    #Generating the boot.txt
    if [ -f "${WORKDIR}/boot.txt" ]; then
        install -Dm644 ${WORKDIR}/boot.txt ${DEPLOYDIR}/boot.txt
        bbnote "boot.txt deployed successfully"
    else
        bbwarn "boot.txt not found"
    fi
    if [ -f "${WORKDIR}/env.txt" ]; then
        install -Dm644 ${WORKDIR}/env.txt ${DEPLOYDIR}/env.txt
        bbnote "env.txt deployed successfully"
    else
        bbwarn "env.txt not found"
    fi
}

