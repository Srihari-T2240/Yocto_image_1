#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <fcntl.h>
#include <poll.h>
#include <time.h>

#define GPIOA_BASE 480
#define ENCODER_PIN 23
#define MEASURE_TIME 60   // seconds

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

int setup_gpio(int gpio)
{
    char path[128], value[16];

    snprintf(value, sizeof(value), "%d", gpio);
    write_sysfs("/sys/class/gpio/export", value);
    usleep(100000);

    snprintf(path, sizeof(path),
             "/sys/class/gpio/gpio%d/direction", gpio);
    write_sysfs(path, "in");

    snprintf(path, sizeof(path),
             "/sys/class/gpio/gpio%d/edge", gpio);
    write_sysfs(path, "rising");   // count rising edges only

    snprintf(path, sizeof(path),
             "/sys/class/gpio/gpio%d/value", gpio);

    int fd = open(path, O_RDONLY);
    if (fd < 0) {
        perror("value open");
        exit(1);
    }

    read(fd, value, sizeof(value));  // clear initial state
    return fd;
}

int main(void)
{
    int gpio = GPIOA_BASE + ENCODER_PIN;
    int fd = setup_gpio(gpio);

    struct pollfd pfd;
    char buf[8];
    unsigned long pulse_count = 0;

    pfd.fd = fd;
    pfd.events = POLLPRI;

    printf("Counting pulses for %d seconds...\n", MEASURE_TIME);

    time_t start = time(NULL);

    while (time(NULL) - start < MEASURE_TIME) {

        int ret = poll(&pfd, 1, -1);   // wait for interrupt

        if (ret > 0 && (pfd.revents & POLLPRI)) {
            lseek(fd, 0, SEEK_SET);
            read(fd, buf, sizeof(buf));
            pulse_count++;
        }
    }

    printf("\nTotal pulses in %d seconds: %lu\n",MEASURE_TIME, pulse_count);

    int rpm_encoder=pulse_count/12;
    printf("\nTotal RPM of encoder in %d seconds: %d\n",MEASURE_TIME, rpm_encoder);

    int rpm_main_shaft=rpm_encoder/29;
    printf("\nTotal RPM of motor in %d seconds: %d\n",MEASURE_TIME, rpm_main_shaft);
    close(fd);

    char val[16];
    snprintf(val, sizeof(val), "%d", gpio);
    write_sysfs("/sys/class/gpio/unexport", val);

    return 0;
}