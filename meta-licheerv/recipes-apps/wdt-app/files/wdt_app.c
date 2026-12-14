#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>
#include <linux/watchdog.h>
#include <sys/ioctl.h>
#include <time.h>

int main()
{
    int fd;
    int timeout = 15;

    fd = open("/dev/watchdog", O_RDWR);
    if (fd < 0) {
        perror("Failed to open /dev/watchdog");
        return -1;
    }

    printf("Watchdog started\n");

    ioctl(fd, WDIOC_SETTIMEOUT, &timeout);
    printf("Timeout set to %d seconds\n", timeout);

    while (1) {
        ioctl(fd, WDIOC_KEEPALIVE, 0);
        printf("Ping watchdog\n");
        sleep(5);
    }

    close(fd);
    return 0;
}
