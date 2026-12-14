#!/bin/bash

echo "========================================"
echo " Yocto Repo Setup Started"
echo "========================================"

START_TIME=$(date)
echo "Start Time : $START_TIME"

# Initialize repo
echo ""
echo "[1/2] Initializing repo..."
repo init -u https://github.com/srihari-balamurugan/Licheervnano-yocto.git -m manifest/default_kirkstone.xml

# Sync repo
echo ""
echo "[2/2] Syncing repo (this may take time)..."
repo sync -j$(nproc)

END_TIME=$(date)

echo ""
echo "========================================"
echo " Repo Setup Completed "
echo " Start Time    : $START_TIME"
echo " Completed Time: $END_TIME"
echo "========================================"