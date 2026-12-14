#include <stdio.h>
#include <fcntl.h>
#include <unistd.h>
#include <linux/input.h>

int main()
{
    int fd;
    struct input_event ev;
    struct timeval press_time, release_time;

    fd = open("/dev/input/event0", O_RDONLY);
    if (fd < 0) {
        perror("open");
        return -1;
    }

    printf("Waiting for button events...\n");

    while (1) {

        if (read(fd, &ev, sizeof(ev)) == sizeof(ev)) {

            if (ev.type == EV_KEY) {

                if (ev.value == 1) {
                    press_time = ev.time;
                    printf("Button Pressed\n");
                }

                if (ev.value == 0) {
                    release_time = ev.time;

                    double duration =
                        (release_time.tv_sec - press_time.tv_sec) +
                        (release_time.tv_usec - press_time.tv_usec)/1000000.0;

                    printf("Button Released\n");
                    printf("Press Duration: %.3f seconds\n\n", duration);
                }
            }
        }
    }

    close(fd);
    return 0;
}

/*
struct input_event {
    struct timeval time;
    unsigned short type;
    unsigned short code;
    unsigned int value;
};
    */