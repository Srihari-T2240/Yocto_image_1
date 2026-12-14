# ==============================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : linux-licheerv-nano.bb
# Description : Linux kernel recipe for LicheeRV Nano platform
#
# Authors:
#   1.Santhosh Govindharaji <santhosh.govindhraji@tessolve.com>
#   2.Sivakumar Kumarasamy <sivakumar.kumarasamy@tessolve.com>
#   3.Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
# ================================================================================
DESCRIPTION = "Production Linux kernel for LicheeRV Nano (SG2002 RISC-V)"
SUMMARY = "LicheeRV Nano Production Kernel"
SECTION = "kernel"

LICENSE = "GPL-2.0-only"
LIC_FILES_CHKSUM = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"

inherit kernel
require recipes-kernel/linux/linux-yocto.inc

PROVIDES += "virtual/kernel"
COMPATIBLE_MACHINE = "(licheerv-nano)"

# -----------------------------------------------------------------------------
# Source Configuration
# -----------------------------------------------------------------------------
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI = " \
    git://github.com/srihari-balamurugan/Licheervnano-kernel.git;branch=main;protocol=https \
    file://0001-disable-mno-ldd-flag.patch \
    file://0001-added-pinctrl.patch \
"

SRCREV = "e658c1640f2e2e0de7865864fa68f3aa8cf33054"

S = "${WORKDIR}/git"

# -----------------------------------------------------------------------------
# Kernel Configuration
# -----------------------------------------------------------------------------
ARCH = "riscv"

KERNEL_IMAGETYPE = "Image"
KERNEL_IMAGETYPES = "Image"
KERNEL_IMAGETYPE_FOR_MAKE = "Image"
KERNEL_IMAGENAME = "Image"

# Use provided defconfig
SRC_URI += "file://sg2002_licheervnano_sd_defconfig"
SRC_URI += "file://minimal-boot.cfg file://minimal-boot.scc"
KERNEL_DEFCONFIG = "sg2002_licheervnano_sd_defconfig"

# Enable config fragment support if needed later0
KERNEL_FEATURES:append = ""

# Skip version sanity for custom vendor kernel
KERNEL_VERSION_SANITY_SKIP = "1"

# Keep modules split for production (recommended)
KERNEL_SPLIT_MODULES = "1"

# Disable configcheck task (optional for vendor kernels)
do_kernel_configcheck[noexec] = "1"
do_compile:append() {
    oe_runmake modules_prepare
}
# -----------------------------------------------------------------------------
# Installation
# -----------------------------------------------------------------------------
do_install:append() {
    oe_runmake modules_install INSTALL_MOD_PATH=${D}
}

FILES:${PN} += " \
    /lib/modules \
"

# Remove QA warning only if absolutely required
INSANE_SKIP:${PN} += "installed-vs-shipped"
