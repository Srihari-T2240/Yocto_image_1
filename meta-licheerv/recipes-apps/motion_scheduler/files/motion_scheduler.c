/*# ===================================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : motion-scheduler.c
# Description : Time-based servo motion scheduler with encoder feedback
#
# Authors:
#   1. Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2. Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
# =====================================================================================*/


#define _POSIX_C_SOURCE 200809L

#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <fcntl.h>
#include <time.h>
#include <math.h>
#include <string.h>

#define MAX_STEPS 5
#define TOLERANCE 3

// -------- PWM CONFIG --------
#define PWM_CHIP "/sys/class/pwm/pwmchip0"
#define PWM_CHANNEL "0"
#define PWM_PATH "/sys/class/pwm/pwmchip0/pwm0"
#define PWM_PERIOD_NS "20000000"

// -------- ENCODER CONFIG --------
#define ENC_GPIO "/sys/class/gpio/gpio60/value"

struct motion_step {
    int time_ms;
    int angle;
    int speed;
};

// Hardcoded Motion Steps
struct motion_step steps[MAX_STEPS] = {
    {0,    0,   20},
    {1000, 90,  20},
    {2000, 45,  15},
    {3000, 120, 25},
    {4000, 0,   20}
};

int total_steps = MAX_STEPS;

int servo_angle = 0;
int encoder_angle = 0;

// ---------------- TIME FUNCTION ----------------
long get_time_ms()
{
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (ts.tv_sec * 1000L) + (ts.tv_nsec / 1000000L);
}

// ---------------- SAFE SYSFS WRITE ----------------
void write_sysfs(const char *path, const char *value)
{
    int fd = open(path, O_WRONLY);
    if (fd < 0) {
        perror("SYSFS write failed");
        return;
    }

    write(fd, value, strlen(value));
    close(fd);
}

// ---------------- PWM INIT ----------------
void pwm_init()
{
    write_sysfs("/sys/class/pwm/pwmchip0/export", PWM_CHANNEL);
    usleep(200000);

    write_sysfs(PWM_PATH "/period", PWM_PERIOD_NS);
    write_sysfs(PWM_PATH "/enable", "1");
}

// ---------------- SET SERVO ANGLE ----------------
void set_servo_angle(int angle)
{
    if (angle < 0) angle = 0;
    if (angle > 180) angle = 180;

    servo_angle = angle;

    int duty_ns = 1000000 + (angle * 1000000 / 180);
    char duty_str[32];

    snprintf(duty_str, sizeof(duty_str), "%d", duty_ns);
    write_sysfs(PWM_PATH "/duty_cycle", duty_str);
}

// ---------------- ENCODER READ ----------------
int get_encoder_angle()
{
    FILE *fp = fopen(ENC_GPIO, "r");
    if (!fp)
        return encoder_angle;

    char val;
    fread(&val, 1, 1, fp);
    fclose(fp);

    if (val == '1')
        encoder_angle = servo_angle;

    return encoder_angle;
}

// ---------------- SMOOTH MOVE ----------------
void move_smooth(int target, int speed)
{
    printf("[RUNNING] Moving to %d°\n", target);

    while (abs(servo_angle - target) > 1)
    {
        if (servo_angle < target)
            servo_angle++;
        else
            servo_angle--;

        set_servo_angle(servo_angle);
        usleep(speed * 1000);
    }

    int actual = get_encoder_angle();
    int error = abs(actual - target);

    if (error > TOLERANCE)
        printf("[ERROR] Deviation %d° detected\n", error);
    else
        printf("[OK] Reached %d° (Actual: %d°)\n", target, actual);
}

// ---------------- MAIN ----------------
int main()
{
    printf("[INFO] Motion Scheduler Started\n");

    pwm_init();

    printf("[INFO] Loaded %d motion steps (Hardcoded)\n", total_steps);

    long start_time = get_time_ms();
    int step_index = 0;

    while (step_index < total_steps)
    {
        long elapsed = get_time_ms() - start_time;

        if (elapsed >= steps[step_index].time_ms)
        {
            printf("\n[TIME %dms] Target: %d° Speed: %d\n",
                   steps[step_index].time_ms,
                   steps[step_index].angle,
                   steps[step_index].speed);

            move_smooth(steps[step_index].angle,
                        steps[step_index].speed);

            step_index++;
        }

        usleep(1000);
    }

    printf("\n[INFO] Motion Schedule Completed\n");
    return 0;
}