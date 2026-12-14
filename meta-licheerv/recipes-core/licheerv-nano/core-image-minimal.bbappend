# ==============================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : core-image-minimal.bbappend
# Description : Core recipe for LicheeRV Nano platform
#
# Authors:
#   1.Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2.Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
#   3.Santhosh Suresh <santhosh.suresh@tessolve.com>
#   4.Dineshkumar Balamurugan <dineshkumar.balamurugan@tessolve.com>
# ==============================================================================


DEPENDS:append:licheerv-nano = " \
    u-boot-licheerv-nano \
    linux-licheerv-nano \
    opensbi \
    u-boot-tools-native \
    dtc-native \
    base-files \
    helloworld \
    gpioctrl \
    usb-gadget \
    swupdate-manual \
    pwm-pos-ctrl \
    fw-speed-ctrl \
    rev-speed-ctrl \
    rpm-counter \
    package-index \
    ultrasonic \
    wifi-autoconnect \
    mpu6050 \
    gpio-api \ 
    uart-api \
"

IMAGE_FEATURES += " allow-empty-password empty-root-password"
IMAGE_INSTALL:append = " kernel-modules kmod"
IMAGE_INSTALL:append = " kernel-module-pwm"
IMAGE_INSTALL:append = " kernel-module-saradc"
#IMAGE_INSTALL:append = " kernel-module-aic8800-wifi"
IMAGE_INSTALL:append = " opkg-feed"
IMAGE_INSTALL:append = " mpu6050"
IMAGE_INSTALL:append = " util-linux"
# Do not automatically install packages that are present only in
# RRECOMMENDS. Any package required by the product must be installed
# explicitly through IMAGE_INSTALL or a production package group.
NO_RECOMMENDATIONS = "1"

# Remove development, debug, SDK, profiling and package-test image features
# if another layer or configuration adds them.
IMAGE_FEATURES:remove = " \
    dbg-pkgs \
    dev-pkgs \
    staticdev-pkgs \
    ptest-pkgs \
    tools-debug \
    tools-profile \
    tools-sdk \
"

# EXTRA_IMAGE_FEATURES is normally intended for local.conf, but remove these
# defensively in case a distro or another included configuration adds them.
EXTRA_IMAGE_FEATURES:remove = " \
    dbg-pkgs \
    dev-pkgs \
    staticdev-pkgs \
    ptest-pkgs \
    tools-debug \
    tools-profile \
    tools-sdk \
"

# Do not install locale payloads unless the product explicitly requires them.
IMAGE_LINGUAS = ""

# Remove the generic firmware umbrella when it was added directly through
# IMAGE_INSTALL. The package contains and recommends firmware for many
# unrelated hardware platforms.
IMAGE_INSTALL:remove = " linux-firmware "

# Remove it if it was introduced through CORE_IMAGE_EXTRA_INSTALL.
CORE_IMAGE_EXTRA_INSTALL:remove = " linux-firmware "

# Explicit firmware allowlist for the LicheeRV Nano.
#
# Retain the AIC8800 package only for board variants/products that require
# the AIC8800 Wi-Fi device.
IMAGE_INSTALL:append = " aic8800-wifi-firmware "

do_create_usb_vendor_flags() {
    install -d ${IMAGE_ROOTFS}/boot
    touch ${IMAGE_ROOTFS}/boot/usb.dev
    touch ${IMAGE_ROOTFS}/boot/usb.ncm
    touch ${IMAGE_ROOTFS}/boot/usb.rndis
}

ROOTFS_POSTPROCESS_COMMAND += "do_create_usb_vendor_flags; "
do_create_itb() {

    bbnote "Creating FIT image"

    export PATH=${RECIPE_SYSROOT_NATIVE}/usr/bin:${PATH}

    ITS=${DEPLOY_DIR_IMAGE}/multi.its
    OUT=${DEPLOY_DIR_IMAGE}/boot.sd

    [ -f "$ITS" ] || bbfatal "multi.its missing"

    ${STAGING_BINDIR_NATIVE}/mkimage \
        -f $ITS $OUT

    [ -f "$OUT" ] || bbfatal "boot.sd not created"
}


do_create_fip() {

    deploy_dir="${DEPLOY_DIR_IMAGE}"

    bbnote "Generating fip.bin in ${deploy_dir}"
    cd "${deploy_dir}" || bbfatal "Deploy dir missing"

    chmod +x fiptool || bbfatal "fiptool missing"

    REQUIRED_FILES="cv181x.bin ddr_param.bin opensbi-fw_dynamic-${MACHINE}.bin u-boot.bin cvirtos.bin"

    for file in $REQUIRED_FILES; do
        [ -f "$file" ] || bbfatal "Missing: $file"
    done

    python3 fiptool \
        --fsbl cv181x.bin \
        --ddr_param ddr_param.bin \
        --opensbi opensbi-fw_dynamic-${MACHINE}.bin \
        --uboot u-boot.bin \
        --rtos cvirtos.bin

    [ -f fip.bin ] || bbfatal "fip.bin not generated"
}

do_create_bootscr() {

    bbnote "Creating boot.scr.uimg"

    TXT=${DEPLOY_DIR_IMAGE}/boot.txt
    SCR=${DEPLOY_DIR_IMAGE}/boot.scr.uimg

    [ -f "$TXT" ] || bbfatal "boot.txt missing"

    ${STAGING_BINDIR_NATIVE}/mkimage \
        -A riscv -T script -C none \
        -n "U-Boot Script" \
        -d $TXT $SCR

    [ -f "$SCR" ] || bbfatal "boot.scr.uimg not created"
}

do_create_uboot_env() {

    bbnote "Creating uboot.env"

    TXT=${DEPLOY_DIR_IMAGE}/env.txt
    ENV=${DEPLOY_DIR_IMAGE}/uboot.env

    [ -f "$TXT" ] || bbfatal "env.txt missing"

    ${STAGING_BINDIR_NATIVE}/mkenvimage \
        -s 0x20000 \
        -o ${ENV} \
        ${TXT}

    [ -f "${ENV}" ] || bbfatal "uboot.env not created"
}

do_pushimg_server() {

    echo "Creating swupdate-src structure..."

    DEST_DIR="${DEPLOY_DIR_IMAGE}/swupdate-src"

    # Clean only within Yocto deploy area (safe)
    rm -rf "${DEST_DIR}"

    mkdir -p "${DEST_DIR}/boot"
    mkdir -p "${DEST_DIR}/rootfs"

    echo "Copying boot files..."

    [ -f "${DEPLOY_DIR_IMAGE}/boot.sd" ] && \
        cp "${DEPLOY_DIR_IMAGE}/boot.sd" "${DEST_DIR}/boot/"

    [ -f "${DEPLOY_DIR_IMAGE}/fip.bin" ] && \
        cp "${DEPLOY_DIR_IMAGE}/fip.bin" "${DEST_DIR}/boot/"

    echo "Copying rootfs..."

    [ -f "${DEPLOY_DIR_IMAGE}/core-image-minimal.ext4" ] && \
        cp "${DEPLOY_DIR_IMAGE}/core-image-minimal.ext4" "${DEST_DIR}/rootfs/"

    echo "Copying swupdate config..."

    [ -f "${IMAGE_ROOTFS}/etc/swupdate.config" ] && \
        cp "${IMAGE_ROOTFS}/etc/swupdate.config" "${DEST_DIR}/"

    echo "Copy completed successfully."
    echo "Artifacts staged at: ${DEST_DIR}"
}

addtask do_create_fip       after do_rootfs before do_image_wic
addtask do_create_itb       after do_create_fip before do_image_wic
addtask do_create_bootscr   after do_create_itb before do_image_wic
addtask do_create_uboot_env     after do_create_bootscr before do_populate_lic_deploy
# addtask do_pushimg_server     after do_image_complete before do_build

inherit ${@'populate_sdk' if d.getVar("GENERATE_SDK") == "1" else ''}