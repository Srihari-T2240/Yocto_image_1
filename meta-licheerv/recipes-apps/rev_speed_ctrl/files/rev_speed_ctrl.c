#include <stdio.h>
#include <stdint.h>
#include <fcntl.h>
#include <unistd.h>
#include <linux/spi/spidev.h>
#include <sys/ioctl.h>

#define SPI_DEVICE "/dev/spidev2.0"
#define CS_GPIO "504"   // A24 → gpio504

// ---------- GPIO helpers ----------

void gpio_write(const char *path, const char *value)
{
    int fd = open(path, O_WRONLY);
    write(fd, value, strlen(value));
    close(fd);
}

void gpio_export()
{
    gpio_write("/sys/class/gpio/export", CS_GPIO);
    usleep(100000);

    char path[64];

    sprintf(path, "/sys/class/gpio/gpio%s/direction", CS_GPIO);
    gpio_write(path, "out");

    sprintf(path, "/sys/class/gpio/gpio%s/value", CS_GPIO);
    gpio_write(path, "1");   // idle HIGH
}

void gpio_set(int val)
{
    char path[64];
    sprintf(path, "/sys/class/gpio/gpio%s/value", CS_GPIO);

    if (val)
        gpio_write(path, "1");
    else
        gpio_write(path, "0");
}

// ---------- SPI transfer ----------

int spi_transfer(int fd, uint8_t *tx, uint8_t *rx, int len)
{
    struct spi_ioc_transfer tr = {
        .tx_buf = (unsigned long)tx,
        .rx_buf = (unsigned long)rx,
        .len = len,
        .speed_hz = 500000,
        .bits_per_word = 8,
    };

    return ioctl(fd, SPI_IOC_MESSAGE(1), &tr);
}

// ---------- MAIN ----------

int main()
{
    int fd = open(SPI_DEVICE, O_RDWR);
    if (fd < 0) {
        perror("SPI open");
        return -1;
    }

    uint8_t mode = SPI_MODE_0;
    ioctl(fd, SPI_IOC_WR_MODE, &mode);

    gpio_export();

    // ===== RESET =====
    uint8_t reset_cmd = 0xC0;

    gpio_set(0);          // CS LOW
    write(fd, &reset_cmd, 1);
    gpio_set(1);          // CS HIGH

    usleep(10000);

    printf("Reset sent\n");

    // ===== READ CANSTAT =====

    uint8_t tx[3] = {0x03, 0x0E, 0x00};
    uint8_t rx[3] = {0};

    gpio_set(0);          // CS LOW
    spi_transfer(fd, tx, rx, 3);
    gpio_set(1);          // CS HIGH

    printf("CANSTAT = 0x%02X\n", rx[2]);

    close(fd);
    return 0;
}