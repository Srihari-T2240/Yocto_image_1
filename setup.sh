#!/bin/bash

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
# File Name        : setup.sh
# File Description : Tessolve Yocto environment setup and layer configuration
#
# =====================================================================================
#
# ============================= Revision History ======================================
# Date        | Author(s)           | Description
# ------------|---------------------|--------------------------------------------------
# 23-Dec-2025 | Santhosh G  (12927) | Added layer validation and error handling
# 23-Jan-2026 | Sivakumar K (13379) | Modified the build path 
# 26-Jan-2026 | Hemappriya V(T1901) | Modified the build path 
# =====================================================================================

CPU_CORES=4
# -------------------------
# Configurable Parameters
# -------------------------
: ${CLEAN_BUILD:=0}
: ${IMAGE:="core-image-minimal"}
: ${MACHINE:="licheerv-nano"}
: ${PARALLEL_JOBS=${CPU_CORES}}
: ${COMPRESSED:=1}
: ${USE_CLANG:=0}
: ${USE_EXTERNAL_SRC:=0}


# -------------------------
# Derived Parameters
# -------------------------
USER=$(whoami)
REPO_DIR=$(pwd)
SANITIZED_REPO=$(echo "$REPO_DIR" | sed 's|/|_|g')
#YOCTO_BUILD_DIR="/tmp/yocto-tmp-${USER}/${SANITIZED_REPO}"
YOCTO_BUILD_DIR="${REPO_DIR}/build"
ARTIFACT_DIR="${YOCTO_BUILD_DIR}/tmp/deploy/images/${MACHINE}"
LOCAL_CONF="${YOCTO_BUILD_DIR}/conf/local.conf"
mkdir -p "$YOCTO_BUILD_DIR"

# bbappend file paths
KERNEL_BBAPPEND="${REPO_DIR}/meta-licheerv/recipes-kernel/linux/linux-licheerv-nano.bbappend"
UBOOT_BBAPPEND="${REPO_DIR}/meta-licheerv/recipes-bsp/u-boot/u-boot-licheerv-nan.bbappend"
OPENSBI_BBAPPEND="${REPO_DIR}/meta-licheerv/recipes-bsp/opensbi/opensbi_1.2.bbappend"

# -------------------------
# environment setup
# -------------------------
export REPO_DIR YOCTO_BUILD_DIR MACHINE PARALLEL_JOBS COMPRESSED USE_CLANG USE_EXTERNAL_SRC
# -------------------------
# Helpers
# -------------------------

ensure_append_once() {
    local file="$1"
    local marker="$2"
    local content="$3"

    mkdir -p "$(dirname "$file")"

    if [[ ! -f "$file" ]]; then
        echo "$content" > "$file"
        echo "Created: $(basename "$file")"
        return
    fi

    if ! grep -q "$marker" "$file"; then
        echo "" >> "$file"
        echo "$content" >> "$file"
        echo "Updated: $(basename "$file") with new block"
    else
        echo "Already exists: $(basename "$file") block ($marker)"
    fi
}

remove_section() {
    local file="$1"
    local marker="$2"

    if [[ -f "$file" ]] && grep -q "$marker" "$file"; then
        sed -i "/${marker}/,/^$/d" "$file"
        echo "Removed block ($marker) from $(basename "$file")"
    fi
}

# -------------------------
# Display build info (Print Only)
# -------------------------

GREEN="\e[1;32m"
YELLOW="\e[1;33m"
BLUE="\e[1;34m"
RESET="\e[0m"

echo "================================================="
echo "           Tessolve Yocto Build Info"
echo "================================================="

echo "Build Configuration:"
echo " Machine            : ${MACHINE}"
echo " Image              : ${IMAGE}"
echo " Build Directory    : ${YOCTO_BUILD_DIR}"
echo " Artifact Directory : ${ARTIFACT_DIR}"
echo " Parallel Jobs      : ${CPU_CORES}"
echo ""

CPU_MODEL=$(lscpu | awk -F: '/Model name/ {print $2}')
MEM_TOTAL=$(free -h | awk '/Mem:/ {print $2}')
DISK_FREE=$(df -h "$YOCTO_BUILD_DIR" | awk 'NR==2 {print $4}')

echo "Host System Info:"
echo " CPU Cores          : $(nproc)"
echo " CPU Model          : ${CPU_MODEL}"
echo " Total RAM          : ${MEM_TOTAL}"
echo " Free Disk Space    : ${DISK_FREE}"
echo ""

echo "================================================="


# -------------------------
# Validate Required Layers
# -------------------------
REQUIRED_DIRS=(
    "openembedded-core"
    "meta-openembedded"
    "meta-riscv"
)

for d in "${REQUIRED_DIRS[@]}"; do
    [[ ! -d "$d" ]] && echo "Missing required dir: $d" && exit 1
done

# -------------------------
# Initialize Yocto
# -------------------------
if [[ ! -f "$LOCAL_CONF" ]]; then
    echo "Initializing Yocto build env..."
    source openembedded-core/oe-init-build-env "$YOCTO_BUILD_DIR"

    LAYERS=(
        "$REPO_DIR/meta-openembedded/meta-oe"
        "$REPO_DIR/meta-openembedded/meta-python"
        "$REPO_DIR/meta-openembedded/meta-networking"
        "$REPO_DIR/meta-licheerv"
    )

    for LAYER in "${LAYERS[@]}"; do
        if [[ -d "$LAYER" ]] && ! bitbake-layers show-layers | grep -q "$LAYER"; then
            bitbake-layers add-layer "$LAYER"
            echo "Added layer: $LAYER"
        fi
    done

    cat >> "$LOCAL_CONF" << EOF


# Tessolve Basic Settings
MACHINE ?= "licheerv-nano"
BB_NUMBER_THREADS = "${CPU_CORES}"
PARALLEL_MAKE = "-j${CPU_CORES}"
EOF
else
    echo "Yocto env already prepared."
fi

if [[ -z "${BUILDDIR-}" ]]; then
    source openembedded-core/oe-init-build-env "$YOCTO_BUILD_DIR"
fi


echo ""
echo "=============================================================="
echo "           Yocto Setup Complete"
echo "=============================================================="
echo "Build Directory     : $YOCTO_BUILD_DIR"
echo "External Source     : $USE_EXTERNAL_SRC"
echo "Compiler            : $([[ "$USE_CLANG" = "1" ]] && echo Clang || echo GCC)"
echo ""
echo "Next Steps:"
echo "  ▶ Build the image       : ./build.sh or bitbake <image-name>"
echo "  ▶ Generate images       : ./genImg.sh"
echo "  ▶ Clean build artifacts : bitbake -c cleanall <image>"
echo "  ▶ Rebuild kernel        : bitbake linux-licheerv-nano"
echo "  ▶ Open BitBake shell    : bitbake -c devshell <recipe>"
echo ""
echo "Helpful Commands:"
echo "  ▶ List images           : bitbake-layers show-recipes \"*-image-*\""
echo "  ▶ List layers           : bitbake-layers show-layers"
echo "  ▶ Check env             : bitbake -e <recipe>"
echo ""
echo "--------------------------------------------------------------"
echo "© 2025 Tessolve Semiconductors Pvt. Ltd."
echo "All rights reserved."
echo "--------------------------------------------------------------"
echo ""


