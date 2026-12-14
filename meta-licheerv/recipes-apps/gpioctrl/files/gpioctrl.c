/*# ==============================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : gpio.ctrl
# Description : GPIO control program for LicheeRV Nano platform
#
# Authors:
#   1.Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2.Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
#
# ================================================================================*/

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <fcntl.h>

#define GPIOA_BASE 480

void write_sysfs(const char *path, const char *value)
{
    int fd = open(path, O_WRONLY);
    if (fd < 0) {
        perror(path);
        exit(1);
    }
    write(fd, value, strlen(value));
    close(fd);
}

int main(void)
{
    char pin_str[8];
    char level_str[8];
    int pin, gpio, level;
    char path[128];
    char value[16];

    while (1) {
        printf("\nEnter pin (A15 to A29) or 0 to exit: ");
        fflush(stdout);

        if (scanf("%7s", pin_str) != 1)
            break;

        if (!strcmp(pin_str, "0")) {
            printf("Exiting...\n");
            break;
        }

        if (pin_str[0] != 'A') {
            printf("Invalid pin format\n");
            continue;
        }

        pin = atoi(&pin_str[1]);
        if (pin < 15 || pin > 29) {
            printf("Pin out of range (A15–A29)\n");
            continue;
        }

        printf("Enter level (high / low): ");
        fflush(stdout);

        if (scanf("%7s", level_str) != 1)
            break;

        if (!strcasecmp(level_str, "high"))
            level = 1;
        else if (!strcasecmp(level_str, "low"))
            level = 0;
        else {
            printf("Invalid level\n");
            continue;
        }

        gpio = GPIOA_BASE + pin;

        printf("Setting A%d (GPIO %d) -> %s\n",pin, gpio, level ? "HIGH" : "LOW");

        /* Export GPIO */
        snprintf(value, sizeof(value), "%d", gpio);
        write_sysfs("/sys/class/gpio/export", value);
        usleep(100000);

        /* Set direction */
        snprintf(path, sizeof(path),"/sys/class/gpio/gpio%d/direction", gpio);
        write_sysfs(path, "out");

        /* Set value */
        snprintf(path, sizeof(path),"/sys/class/gpio/gpio%d/value", gpio);
        write_sysfs(path, level ? "1" : "0");

        printf("Done.\n");
    }

    return 0;
}
