# ==============================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : swupdate-manual.bb
# Description : SWUpdate helper utilities for U-Boot, kernel, and rootfs update on LicheeRV Nano
#
# Authors:
#   1.Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2.Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
#
# ==============================================================================

SUMMARY = "Software Update files for LicheeRV Nano"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "file://swupdate.c file://S23checkswupdate"
S = "${WORKDIR}"

RDEPENDS:${PN} = "busybox"
do_compile[nostamp] = "1"
do_compile() {

    # ---- Build binary ----
    ${CC} ${CFLAGS} ${LDFLAGS} swupdate.c -o swupdate

    VERSION_FILE=${THISDIR}/swupdate-version.txt

    # ---- Load previous version ----
    if [ -f $VERSION_FILE ]; then
       VERSION=$(cat $VERSION_FILE)
    else
        VERSION="1.0"
    fi

    # ---- Increment by 0.1 ----
    NEW_VERSION=$(awk "BEGIN { printf \"%.1f\", $VERSION + 0.1 }")

    echo $NEW_VERSION > $VERSION_FILE

    # ---- Generate config ----
    printf "SERVER=http://172.17.32.231\n" >  ${WORKDIR}/swupdate.config
    printf "FIP_PATH=/boot/fip.bin\n" >> ${WORKDIR}/swupdate.config
    printf "KERNEL_PATH=/boot/boot.sd\n" >> ${WORKDIR}/swupdate.config
    printf "ROOTFS_PATH=/rootfs/core-image-minimal.ext4\n" >> ${WORKDIR}/swupdate.config
    printf "DATE=%s\n" "$(date +%Y-%m-%d)" >> ${WORKDIR}/swupdate.config
    printf "BUILD_TIME=%s\n" "$(date +%H:%M:%S)" >> ${WORKDIR}/swupdate.config
    printf "VERSION=%s\n" "$NEW_VERSION" >> ${WORKDIR}/swupdate.config
}

do_install() {

    install -d ${D}${bindir}
    install -m 0755 swupdate ${D}${bindir}/swupdate

    install -d ${D}/etc
    install -m 0644 ${WORKDIR}/swupdate.config ${D}/etc/swupdate.config

    install -d ${D}${sysconfdir}/rcS.d
    install -m 0755 ${WORKDIR}/S23checkswupdate ${D}${sysconfdir}/rcS.d/S23checkswupdate
}

FILES:${PN} += "/etc/swupdate.config"