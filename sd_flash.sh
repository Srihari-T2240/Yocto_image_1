#!/bin/bash

# =====================================================
# Script Name : sd_flash.sh
# Description : Auto-detect SD card and flash Yocto image
# Usage       : sudo ./sd_flash.sh
# =====================================================

# -------------------------
# Config
# -------------------------

BS="4M"
MACHINE="licheerv-nano"

# -------------------------
# Root Check
# -------------------------

if [[ $EUID -ne 0 ]]; then
  echo "ERROR: Run as root (use sudo)"
  exit 1
fi

# -------------------------
# Find Latest Image
# -------------------------

ARTIFACT_DIR="${YOCTO_BUILD_DIR:-$(pwd)/build}/tmp-glibc/deploy/images/${MACHINE}"

IMAGE_FILE=$(ls -t ${ARTIFACT_DIR}/core-image-minimal*.wic 2>/dev/null | head -n 1)

if [[ -z "$IMAGE_FILE" ]]; then
  echo "ERROR: No WIC image found in $ARTIFACT_DIR"
  exit 1
fi

# -------------------------
# Auto Detect Removable Device
# -------------------------

TARGET_DEV=$(lsblk -dpno NAME,RM,TYPE | awk '$2=="1" && $3=="disk" {print $1}' | head -n 1)

if [[ -z "$TARGET_DEV" ]]; then
  echo "ERROR: No removable SD/USB device detected"
  lsblk
  exit 1
fi

# -------------------------
# Safety Check (avoid system disk)
# -------------------------

ROOT_DISK=$(lsblk -no PKNAME "$(df / | tail -1 | awk '{print $1}')" 2>/dev/null)

if [[ "$TARGET_DEV" == "/dev/${ROOT_DISK}" ]]; then
  echo "ERROR: Detected device is system disk. Aborting."
  exit 1
fi

# -------------------------
# Summary
# -------------------------

echo "================================================="
echo " Yocto SD Card Flash Utility"
echo "================================================="
echo " Image File : $IMAGE_FILE"
echo " Target Dev : $TARGET_DEV"
echo " Block Size : $BS"
echo "================================================="
echo ""

read -p "***This will ERASE $TARGET_DEV. Press ENTER to continue or type 'no' to abort: " confirm

if [[ "$confirm" == "no" ]]; then
  echo "Aborted by user."
  exit 1
fi

# -------------------------
# Unmount Existing Partitions
# -------------------------

echo "Unmounting partitions..."
umount "${TARGET_DEV}"* 2>/dev/null || true

echo "Zero erasing first 1GB of device..."

dd if=/dev/zero of="$TARGET_DEV" bs=4M count=256 status=progress conv=fsync

sync

# -------------------------
# Flash Image
# -------------------------

echo "Flashing image..."
dd if="$IMAGE_FILE" of="$TARGET_DEV" bs="$BS" status=progress conv=fsync

# -------------------------
# Sync
# -------------------------

sync

echo ""
echo "================================================="
echo " SD Card Flash Completed Successfully"
echo " Device : $TARGET_DEV"
echo "================================================="
