#include "gpio-api.h"
#include <string.h>
#include <unistd.h>
#include <fcntl.h>

#define GPIOA_BASE 480

/* Helper */
static void write_sysfs(const char *path, const char *value)
{
    int fd = open(path, O_WRONLY);
    if (fd < 0) {
        perror(path);
        return;
    }
    write(fd, value, strlen(value));
    close(fd);
}

/* Main API */
int gpio_set_value(const char *pin_str, const char *level_str)
{
    int pin, gpio, level;
    char path[128];
    char value[16];

    /* Validate pin */
    if (!pin_str || pin_str[0] != 'A') {
        printf("Invalid pin format\n");
        return -1;
    }

    pin = atoi(&pin_str[1]);
    if (pin < 15 || pin > 29) {
        printf("Pin out of range (A15–A29)\n");
        return -1;
    }

    /* Validate level */
    if (!strcasecmp(level_str, "high"))
        level = 1;
    else if (!strcasecmp(level_str, "low"))
        level = 0;
    else {
        printf("Invalid level\n");
        return -1;
    }

    /* FIXED mapping */
    gpio = GPIOA_BASE + (pin - 15);

    printf("Setting %s (GPIO %d) -> %s\n",
           pin_str, gpio, level ? "HIGH" : "LOW");

    /* Export */
    snprintf(value, sizeof(value), "%d", gpio);
    write_sysfs("/sys/class/gpio/export", value);
    usleep(100000);

    /* Direction */
    snprintf(path, sizeof(path),
             "/sys/class/gpio/gpio%d/direction", gpio);
    write_sysfs(path, "out");

    /* Value */
    snprintf(path, sizeof(path),
             "/sys/class/gpio/gpio%d/value", gpio);
    write_sysfs(path, level ? "1" : "0");

    return 0;
}