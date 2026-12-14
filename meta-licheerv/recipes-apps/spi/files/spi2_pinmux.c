/*
 * MCP2515 CAN Integration – SPI2 Pin Configuration
 *
 * Description:
 * This configuration enables SPI2 hardware interface and required
 * GPIOs for interfacing the external MCP2515 CAN controller.
 *
 * SPI2 Hardware Pins:
 *   - MOSI : SPI2 MOSI (SoC hardware pin)
 *   - MISO : SPI2 MISO (SoC hardware pin)
 *   - SCLK : SPI2 SCLK (SoC hardware pin)
 *
 * GPIO Assignments:
 *   - CS  : GPIOA24 (Active Low)
 *   - INT : GPIOA18 (Edge Falling Interrupt)
 *
 * Notes:
 *   - External oscillator: 8 MHz
 *   - Interrupt routed via porta → PLIC
 *   - #interrupt-cells = <2> added to porta interrupt-controller
 *   - Verified in loopback mode at 500 kbps
 *
 * Authors:
 *   Santhosh S (T1896)
 *   Dineshkumar BA (T1899)
 */


#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <sys/mman.h>
#include <unistd.h>
#include <stdint.h>

#define MAP_SIZE 4096UL
#define MAP_MASK (MAP_SIZE - 1)

/* SPI2 Pins */
#define P21_MISO 0x030010DC
#define P22_MOSI 0x030010E0
#define P23_SCK  0x030010E4

/* Your required GPIO pins */
#define A18_INT  0x03001048
#define A24_CS   0x03001060

void write_reg(int fd, off_t target, uint8_t value)
{
    void *map_base;
    volatile uint8_t *virt_addr;

    map_base = mmap(NULL, MAP_SIZE, PROT_READ | PROT_WRITE,
                    MAP_SHARED, fd, target & ~MAP_MASK);

    if (map_base == MAP_FAILED) {
        perror("mmap");
        exit(1);
    }

    virt_addr = (volatile uint8_t *)((uint8_t *)map_base + (target & MAP_MASK));

    *virt_addr = value;

    munmap(map_base, MAP_SIZE);
}

int main()
{
    int fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (fd == -1) {
        perror("open");
        return 1;
    }

    /* Configure SPI2 pins (alternate function = 0x01 as in your original code) */
    write_reg(fd, P21_MISO, 0x01);
    write_reg(fd, P22_MOSI, 0x01);
    write_reg(fd, P23_SCK,  0x01);

    /* Configure CS (A24) as GPIO mode = 0x03 */
    write_reg(fd, A24_CS, 0x03);

    /* Configure INT (A18) as GPIO mode = 0x03 */
    write_reg(fd, A18_INT, 0x03);

    close(fd);

    printf("SPI2 pinmux configured successfully\n");

    return 0;
}