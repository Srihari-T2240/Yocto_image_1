/*
# ==============================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : swupdate.c
# Description : SWUpdate helper utilities for U-Boot, kernel, and rootfs update on LicheeRV Nano
#
# Authors:
#   1.Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2.Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
#
# ==============================================================================
*/



#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define BOOT_PART   "/dev/mmcblk0p1"
#define ROOTFS_A    "/dev/mmcblk0p2"
#define ROOTFS_B    "/dev/mmcblk0p3"

#define BOOT_MOUNT  "/mnt/boot"
#define CONFIG_FILE "/etc/swupdate.config"
#define MAX_LINE    512


/* ---------- Read KEY=value from config ---------- */

int get_config(const char *key, char *value, size_t size)
{
    FILE *fp = fopen(CONFIG_FILE, "r");
    if (!fp) {
        perror("Config open failed");
        return -1;
    }

    char line[MAX_LINE];
    size_t klen = strlen(key);

    while (fgets(line, sizeof(line), fp)) {
        if (strncmp(line, key, klen) == 0 && line[klen] == '=') {

            strncpy(value, line + klen + 1, size - 1);
            value[size - 1] = '\0';
            value[strcspn(value, "\r\n")] = 0;

            fclose(fp);
            return 0;
        }
    }

    fclose(fp);
    return -1;
}


/* ---------- Build full URL ---------- */

int build_url(const char *path_key, char *url, size_t size)
{
    char server[256];
    char path[256];

    if (get_config("SERVER", server, sizeof(server)) != 0)
        return -1;

    if (get_config(path_key, path, sizeof(path)) != 0)
        return -1;

    snprintf(url, size, "%s%s", server, path);
    return 0;
}


/* ---------- Run shell command ---------- */

int run_cmd(const char *cmd)
{
    printf(">> %s\n", cmd);
    int ret = system(cmd);

    if (ret != 0) {
        printf("ERROR executing: %s\n", cmd);
        return -1;
    }

    return 0;
}


/* ---------- Detect active root ---------- */

int get_active_root(char *active_dev)
{
    FILE *fp = fopen("/proc/cmdline", "r");
    if (!fp)
        return -1;

    char buffer[512];
    fgets(buffer, sizeof(buffer), fp);
    fclose(fp);

    if (strstr(buffer, ROOTFS_A)) {
        strcpy(active_dev, ROOTFS_A);
        return 0;
    }

    if (strstr(buffer, ROOTFS_B)) {
        strcpy(active_dev, ROOTFS_B);
        return 0;
    }

    return -1;
}


/* ================== MAIN ================== */

int main()
{
    char url[512];
    char cmd[512];
    char active_dev[32];
    char target_dev[32];

    printf("=== OTA Update Started ===\n");

    /* ================= FIP ================= */

    printf("\n=== FIP Update Started ===\n");

    if (build_url("FIP_PATH", url, sizeof(url)) != 0) {
        printf("FIP_PATH missing\n");
        return 1;
    }

    run_cmd("mkdir -p " BOOT_MOUNT);

    if (run_cmd("mount -t vfat " BOOT_PART " " BOOT_MOUNT) != 0)
        return 1;

    run_cmd("rm -f " BOOT_MOUNT "/fip.bin");

    snprintf(cmd, sizeof(cmd),
             "wget -O %s/fip.bin %s", BOOT_MOUNT, url);

    if (run_cmd(cmd) != 0) {
        run_cmd("umount " BOOT_MOUNT);
        return 1;
    }

    run_cmd("sync");
    run_cmd("umount " BOOT_MOUNT);

    printf("=== FIP Update Done ===\n");


    /* ================= KERNEL ================= */

    printf("\n=== Kernel Update Started ===\n");

    if (build_url("KERNEL_PATH", url, sizeof(url)) != 0) {
        printf("KERNEL_PATH missing\n");
        return 1;
    }

    run_cmd("mkdir -p " BOOT_MOUNT);

    if (run_cmd("mount -t vfat " BOOT_PART " " BOOT_MOUNT) != 0)
        return 1;

    run_cmd("rm -f " BOOT_MOUNT "/boot.sd");

    snprintf(cmd, sizeof(cmd),
             "wget -O %s/boot.sd %s", BOOT_MOUNT, url);

    if (run_cmd(cmd) != 0) {
        run_cmd("umount " BOOT_MOUNT);
        return 1;
    }

    run_cmd("sync");
    run_cmd("umount " BOOT_MOUNT);

    printf("=== Kernel Update Done ===\n");


    /* ================= ROOTFS A/B ================= */

    printf("\n=== RootFS Update Started ===\n");

    if (get_active_root(active_dev) != 0) {
        printf("Cannot detect active rootfs\n");
        return 1;
    }

    strcpy(target_dev,
           strcmp(active_dev, ROOTFS_A) == 0 ? ROOTFS_B : ROOTFS_A);

    printf("Updating inactive partition: %s\n", target_dev);

    if (build_url("ROOTFS_PATH", url, sizeof(url)) != 0) {
        printf("ROOTFS_PATH missing\n");
        return 1;
    }

    snprintf(cmd, sizeof(cmd),
        "wget -t 3 -T 60 -O- %s | dd of=%s bs=4M oflag=direct iflag=fullblock",
        url, target_dev);

    if (run_cmd(cmd) != 0)
        return 1;

    run_cmd("sync");

    snprintf(cmd, sizeof(cmd), "e2fsck -p %s", target_dev);
    if (run_cmd(cmd) != 0)
        return 1;


    /* ================= SWITCH BOOT ================= */

    run_cmd("mkdir -p " BOOT_MOUNT);

    if (run_cmd("mount " BOOT_PART " " BOOT_MOUNT) != 0)
        return 1;

    FILE *fp = fopen("/etc/fw_env.config", "w");
    if (!fp) {
        perror("fw_env.config write failed");
        return 1;
    }

    fprintf(fp, BOOT_MOUNT "/uboot.env 0x0 0x20000 0x20000\n");
    fclose(fp);

    snprintf(cmd, sizeof(cmd),
             "fw_setenv rootdev %s", target_dev);

    if (run_cmd(cmd) != 0)
        return 1;

    run_cmd("umount " BOOT_MOUNT);


    printf("\n=== Update Successful — Rebooting ===\n");

    run_cmd("reboot");

    return 0;
}