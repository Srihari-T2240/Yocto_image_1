#ifndef UART_API_H
#define UART_API_H

#include <termios.h>
#include <unistd.h>
#include <fcntl.h>
#include <stdio.h>
#include <string.h>

int uart_open(const char *device, int baudrate);
ssize_t uart_write(int fd, const char *data, size_t len);
ssize_t uart_read(int fd, char *buf, size_t len);
void uart_close(int fd);

#endif