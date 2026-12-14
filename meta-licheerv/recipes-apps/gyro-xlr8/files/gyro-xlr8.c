/*# ==============================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# This software and its associated documentation are confidential and
# proprietary information of Tessolve. Unauthorized reproduction, use,
# distribution, or disclosure of this material, in whole or in part, is
# strictly prohibited without prior written permission from Tessolve.
#
# File Name   : gyro-xlr8.c
# DESCRIPTION : Reads from mpu6050 Driver and prints in userspace
#
# Authors:
#   1.Santhosh Suresh <santhosh.suresh@tessolve.com>
#   2.Dineshkumar Balamurugan <dineshkumar.balamurugran@tessolve.com>
# ==============================================================================*/

#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <math.h>
#include <time.h>

#define PATH_ACCEL_X "/sys/bus/i2c/devices/1-0068/accel_x"
#define PATH_ACCEL_Y "/sys/bus/i2c/devices/1-0068/accel_y"
#define PATH_ACCEL_Z "/sys/bus/i2c/devices/1-0068/accel_z"

#define PATH_GYRO_X "/sys/bus/i2c/devices/1-0068/gyro_x"
#define PATH_GYRO_Y "/sys/bus/i2c/devices/1-0068/gyro_y"
#define PATH_GYRO_Z "/sys/bus/i2c/devices/1-0068/gyro_z"

#define PATH_TEMP "/sys/bus/i2c/devices/1-0068/temp"

#define ACCEL_SCALE 16384.0
#define GYRO_SCALE 131.0
#define FILTER_ALPHA 0.98


int read_sysfs(const char *path)
{
    FILE *fp;
    int val = 0;

    fp = fopen(path,"r");
    if(!fp)
        return 0;

    fscanf(fp,"%d",&val);
    fclose(fp);

    return val;
}


void draw_layout()
{
    printf("\033[2J");
    printf("\033[H");

    printf("=====================================================\n");
    printf("              MPU6050 AVIONICS TERMINAL\n");
    printf("=====================================================\n");

    printf("\nOrientation\n");
    printf("Pitch : \n");
    printf("Roll  : \n");

    printf("\nGyroscope (deg/s)\n");
    printf("X : \n");
    printf("Y : \n");
    printf("Z : \n");
    printf("Total Rate : \n");

    printf("\nAcceleration (g)\n");
    printf("X : \n");
    printf("Y : \n");
    printf("Z : \n");
    printf("Total Accel : \n");

    printf("\nTemperature\n");
    printf("Temp : \n");

    printf("\nSystem Status\n");
    printf("Motion State : \n");
    printf("Sensor Health: \n");
    printf("Update Rate  : \n");
}


const char* motion_state(float accel_mag, float gyro_mag)
{
    if(gyro_mag > 5)
        return "ROTATING";

    if(accel_mag > 1.2 || accel_mag < 0.8)
        return "MOVING";

    return "STATIONARY";
}


const char* sensor_health(float accel_mag)
{
    if(accel_mag > 1.5 || accel_mag < 0.5)
        return "UNSTABLE";

    return "OK";
}


int main()
{
    float pitch=0, roll=0;
    struct timespec prev, now;

    setbuf(stdout,NULL);

    draw_layout();

    clock_gettime(CLOCK_MONOTONIC,&prev);

    while(1)
    {
        int ax = read_sysfs(PATH_ACCEL_X);
        int ay = read_sysfs(PATH_ACCEL_Y);
        int az = read_sysfs(PATH_ACCEL_Z);

        int gx = read_sysfs(PATH_GYRO_X);
        int gy = read_sysfs(PATH_GYRO_Y);
        int gz = read_sysfs(PATH_GYRO_Z);

        int temp_raw = read_sysfs(PATH_TEMP);

        float accel_x=ax/ACCEL_SCALE;
        float accel_y=ay/ACCEL_SCALE;
        float accel_z=az/ACCEL_SCALE;

        float gyro_x=gx/GYRO_SCALE;
        float gyro_y=gy/GYRO_SCALE;
        float gyro_z=gz/GYRO_SCALE;

        float temp_c = temp_raw/340.0 + 36.53;

        float accel_mag=sqrt(accel_x*accel_x +
                             accel_y*accel_y +
                             accel_z*accel_z);

        float gyro_mag=sqrt(gyro_x*gyro_x +
                            gyro_y*gyro_y +
                            gyro_z*gyro_z);

        clock_gettime(CLOCK_MONOTONIC,&now);

        float dt=(now.tv_sec-prev.tv_sec) +
                 (now.tv_nsec-prev.tv_nsec)/1000000000.0;

        prev=now;

        float accel_pitch =
        atan2(accel_x,sqrt(accel_y*accel_y + accel_z*accel_z))*180/M_PI;

        float accel_roll =
        atan2(accel_y,sqrt(accel_x*accel_x + accel_z*accel_z))*180/M_PI;

        pitch =
        FILTER_ALPHA*(pitch + gyro_y*dt) +
        (1-FILTER_ALPHA)*accel_pitch;

        roll =
        FILTER_ALPHA*(roll + gyro_x*dt) +
        (1-FILTER_ALPHA)*accel_roll;

        float update_rate = 1.0/dt;

        /* Cursor updates */

        printf("\033[6;10H%6.2f deg", pitch);
        printf("\033[7;10H%6.2f deg", roll);

        printf("\033[10;10H%6.2f", gyro_x);
        printf("\033[11;10H%6.2f", gyro_y);
        printf("\033[12;10H%6.2f", gyro_z);
        printf("\033[13;15H%6.2f deg/s", gyro_mag);

        printf("\033[16;10H%6.3f", accel_x);
        printf("\033[17;10H%6.3f", accel_y);
        printf("\033[18;10H%6.3f", accel_z);
        printf("\033[19;15H%6.3f g", accel_mag);

        printf("\033[22;10H%6.2f C", temp_c);

        printf("\033[25;16H%-10s", motion_state(accel_mag,gyro_mag));
        printf("\033[26;16H%-10s", sensor_health(accel_mag));
        printf("\033[27;16H%6.1f Hz", update_rate);

        usleep(150000);
    }

    return 0;
}