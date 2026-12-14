#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>
#include <linux/watchdog.h>
#include <sys/ioctl.h>
#include <signal.h>

static int fd = -1;

void cleanup(int sig)
{
    if (fd >= 0) {
        printf("Stopping watchdog safely...\n");
        ioctl(fd, WDIOC_KEEPALIVE, 0);
        close(fd);
    }
    exit(0);
}

int main()
{
    int timeout = 20;

    signal(SIGINT, cleanup);
    signal(SIGTERM, cleanup);

    fd = open("/dev/watchdog", O_RDWR);
    if (fd < 0) {
        perror("Cannot open /dev/watchdog");
        return -1;
    }

    if (ioctl(fd, WDIOC_SETTIMEOUT, &timeout) < 0) {
        perror("Failed to set timeout");
    }

    printf("System Guardian started. Timeout = %d sec\n", timeout);

    while (1) {
        ioctl(fd, WDIOC_KEEPALIVE, 0);
        sleep(5);
    }

    return 0;
}