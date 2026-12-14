/*# ==============================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : fw_speed_ctrl.c
# Description : Forward speed control program for LicheeRV Nano platform
#
# Authors:
#   1.Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2.Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
# ==============================================================================*/

#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

#define PWM_CHIP "/sys/class/pwm/pwmchip4"
#define PWM_PATH "/sys/class/pwm/pwmchip4/pwm3"
#define PWM_NUM  "3"

#define PERIOD_NS 20000000   // 20 ms → 50 Hz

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

    // Pin mux (keep your original)
    system("devmem2 0x03001064 b 0x2 > /dev/null");

    // Export PWM (ignore if already exported)
    sprintf(path, PWM_CHIP "/export");
    write_file(path, PWM_NUM);

    usleep(500000);

    // Disable before config
    sprintf(path, PWM_PATH "/enable");
    write_file(path, "0");

    // Set period
    sprintf(path, PWM_PATH "/period");
    sprintf(buffer, "%d", PERIOD_NS);
    write_file(path, buffer);

    // Start with 0% duty
    sprintf(path, PWM_PATH "/duty_cycle");
    write_file(path, "0");

    // Enable PWM
    sprintf(path, PWM_PATH "/enable");
    write_file(path, "1");
}

void set_duty(int percent)
{
    if (percent < 0) percent = 0;
    if (percent > 100) percent = 100;

    int duty = (PERIOD_NS * percent) / 100;

    char path[128];
    char duty_str[32];

    sprintf(path, PWM_PATH "/duty_cycle");
    sprintf(duty_str, "%d", duty);
    write_file(path, duty_str);

    printf("PWM Duty set to %d%% (duty_ns = %d)\n", percent, duty);
}

int main()
{
    int percent;

    setup_pwm();

    printf("\nPWM Duty Control Started\n");

    while (1)
    {
        printf("\nEnter duty (0–100%%)\n");
        printf("Special commands:\n");
        printf("  -1 → Exit\n");
        printf("Input: ");

        if (scanf("%d", &percent) != 1) {
            printf("Invalid input!\n");
            while (getchar() != '\n');
            continue;
        }

        if (percent == -1)
        {
            printf("Exiting...\n");
            break;
        }
        else if (percent >= 0 && percent <= 100)
        {
            set_duty(percent);
        }
        else
        {
            printf("Invalid range! Enter 0–100\n");
        }
    }

    return 0;
}