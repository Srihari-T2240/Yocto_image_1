#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <fcntl.h>
#include <time.h>

#define TRIG_GPIO 504
#define ECHO_GPIO 505

void write_gpio(int gpio, int value) {
    char path[64];
    int fd;

    snprintf(path, sizeof(path), "/sys/class/gpio/gpio%d/value", gpio);
    fd = open(path, O_WRONLY);
    if(fd < 0) { perror("open"); return; }
    if(value)
        write(fd, "1", 1);
    else
        write(fd, "0", 1);
    close(fd);
}

int read_gpio(int gpio) {
    char path[64], value_str[3];
    int fd;
    snprintf(path, sizeof(path), "/sys/class/gpio/gpio%d/value", gpio);
    fd = open(path, O_RDONLY);
    if(fd < 0) { perror("open"); return -1; }
    read(fd, value_str, 3);
    close(fd);
    return atoi(value_str);
}

long measure_distance() {
    struct timespec start, end;
    long duration_us;

    write_gpio(TRIG_GPIO, 1);
    usleep(10);
    write_gpio(TRIG_GPIO, 0);

    while(read_gpio(ECHO_GPIO) == 0);
    clock_gettime(CLOCK_MONOTONIC, &start);

    while(read_gpio(ECHO_GPIO) == 1);
    clock_gettime(CLOCK_MONOTONIC, &end);

    duration_us = (end.tv_sec - start.tv_sec) * 1000000 + 
                  (end.tv_nsec - start.tv_nsec) / 1000;

    return duration_us * 343 / 2000; // distance in cm
}

int main() {
    long distance = measure_distance();
    printf("Distance: %ld cm\n", distance);
    return 0;
}