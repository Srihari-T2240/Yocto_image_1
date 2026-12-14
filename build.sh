#!/bin/bash

# Load environment
source setup.sh

START_TIME=$(date)

echo "========================================"
echo " Yocto Build Started"
echo " Start Time : $START_TIME"
echo "========================================"

echo "[1/4] Building U-Boot..."
bitbake u-boot-licheerv-nano
echo "✔  U-Boot build done"

echo "[2/4] Building OpenSBI..."
bitbake opensbi
echo "✔  OpenSBI build done"

echo "[3/4] Building Linux Kernel..."
bitbake linux-licheerv-nano
bitbake  aic8800-wifi
echo "✔  Kernel build done"

echo "[4/4] Building RootFS..."
bitbake core-image-minimal
echo "✔  RootFS build done"

END_TIME=$(date)

echo "========================================"
echo " Build Completed Successfully "
echo " Start Time    : $START_TIME"
echo " Completed Time: $END_TIME"
echo "========================================"