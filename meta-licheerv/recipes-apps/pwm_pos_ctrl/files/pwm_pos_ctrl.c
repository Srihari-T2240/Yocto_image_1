/*# =======================================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : pwm-pos-ctrl.c
# Description : PWM position control application using PWM servo motor for LicheeRV Nano
#
# Authors:
#   1. Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2. Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
# =======================================================================================*/

#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

#define PWM_CHIP "/sys/class/pwm/pwmchip4"
#define PWM_PATH "/sys/class/pwm/pwmchip4/pwm3"
#define PWM_NUM  "3"
#define PERIOD_NS 20000000

void write_file(const char *path, const char *value)
{
    FILE *fp = fopen(path, "w");
    if (!fp) {
        perror("File open failed");
        return;
    }
    fprintf(fp, "%s", value);
    fclose(fp);
}

void setup_pwm()
{
    char path[128];
    char buffer[32];

    system("devmem2 0x03001064 b 0x2 > /dev/null");

    // Try exporting (ignore if already exported)
    sprintf(path, PWM_CHIP "/export");
    write_file(path, PWM_NUM);

    usleep(500000);

    // Disable before configuration
    sprintf(path, PWM_PATH "/enable");
    write_file(path, "0");

    // Set period
    sprintf(path, PWM_PATH "/period");
    sprintf(buffer, "%d", PERIOD_NS);
    write_file(path, buffer);

    // Set initial duty (center)
    sprintf(path, PWM_PATH "/duty_cycle");
    write_file(path, "1500000");

    // Enable
    sprintf(path, PWM_PATH "/enable");
    write_file(path, "1");
}

void set_angle(int angle)
{
    if (angle < 0) angle = 0;
    if (angle > 180) angle = 180;

    // 0° = 500000
    // 180° = 2500000
    int duty = 500000 + ((angle * 2000000) / 180);

    char path[128];
    char duty_str[32];

    sprintf(path, PWM_PATH "/duty_cycle");
    sprintf(duty_str, "%d", duty);
    write_file(path, duty_str);

    printf("Servo set to %d° (duty=%d)\n", angle, duty);
}

void sweep_test()
{
    printf("Running sweep test 0→180→0...\n");

    for (int a = 0; a <= 180; a += 10) {
        set_angle(a);
        usleep(100000);
    }

    for (int a = 180; a >= 0; a -= 10) {
        set_angle(a);
        usleep(100000);
    }
}

int main()
{
    int angle;

    setup_pwm();

    printf("\nServo Control Started\n");

    while (1)
    {
        printf("\nEnter angle (0-180)\n");
        printf("Special commands:\n");
        printf("  -1  → Exit\n");
        printf("  999 → Sweep test\n");
        printf("Input: ");

        if (scanf("%d", &angle) != 1) {
            printf("Invalid input!\n");
            while (getchar() != '\n'); // clear buffer
            continue;
        }

        if (angle == -1)
        {
            printf("Exiting...\n");
            break;
        }
        else if (angle == 999)
        {
            sweep_test();
        }
        else if (angle >= 0 && angle <= 180)
        {
            set_angle(angle);
        }
        else
        {
            printf("Invalid range! Enter 0–180\n");
        }
    }

    return 0;
}
