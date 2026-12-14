#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>
#include <linux/i2c-dev.h>
#include <sys/ioctl.h>
#include <string.h>
#include <stdint.h>
#include "font5x8.h"
#define I2C_BUS "/dev/i2c-1"
#define OLED_ADDR 0x3C

#define OLED_CMD  0x00
#define OLED_DATA 0x40

#define OLED_WIDTH 128
#define CHAR_WIDTH 6   // 5 + space
#define MAX_CHARS (OLED_WIDTH / CHAR_WIDTH)

// ================= I2C =================
int open_i2c() {
    int file = open(I2C_BUS, O_RDWR);
    if (file < 0) { perror("I2C open"); exit(1); }
    if (ioctl(file, I2C_SLAVE, OLED_ADDR) < 0) { perror("I2C ioctl"); exit(1); }
    return file;
}

void write_cmd(int file, uint8_t cmd) {
    uint8_t buf[2] = {OLED_CMD, cmd};
    write(file, buf, 2);
}

void write_data(int file, uint8_t *data, int size) {
    uint8_t buf[129];
    buf[0] = OLED_DATA;
    memcpy(&buf[1], data, size);
    write(file, buf, size + 1);
}

// ================= OLED =================
void oled_init(int f) {
    write_cmd(f,0xAE);
    write_cmd(f,0xD5); write_cmd(f,0x80);
    write_cmd(f,0xA8); write_cmd(f,0x3F);
    write_cmd(f,0xD3); write_cmd(f,0x00);
    write_cmd(f,0x40);
    write_cmd(f,0xAD); write_cmd(f,0x8B);
    write_cmd(f,0xA1);
    write_cmd(f,0xC8);
    write_cmd(f,0xDA); write_cmd(f,0x12);
    write_cmd(f,0x81); write_cmd(f,0x7F);
    write_cmd(f,0xA4);
    write_cmd(f,0xA6);
    write_cmd(f,0xAF);
}

void oled_clear(int f) {
    uint8_t zero[128]={0};
    for(int p=0;p<8;p++){
        write_cmd(f,0xB0+p);
        write_cmd(f,0x02);
        write_cmd(f,0x10);
        write_data(f,zero,128);
    }
}

void oled_set_cursor(int f,int page,int col){
    write_cmd(f,0xB0+page);
    write_cmd(f,0x02+(col&0x0F));
    write_cmd(f,0x10+(col>>4));
}

// ================= PRINT =================
void oled_print_char(int f,char c){
    if(c<32||c>127) c='?';

    uint8_t buf[6];
    int idx=c-32;

    for(int i=0;i<5;i++)
        buf[i]=font5x8[idx][i];

    buf[5]=0x00;
    write_data(f,buf,6);
}

// Center + wrap + multiline
void oled_print_text(int f,const char *text){
    int len=strlen(text);
    int chars_per_line=MAX_CHARS;

    int start=0;
    int page=0;

    while(start<len && page<=6){
        int remaining=len-start;
        int line_len = remaining > chars_per_line ? chars_per_line : remaining;

        int col = (OLED_WIDTH - (line_len*CHAR_WIDTH)) / 2;

        oled_set_cursor(f,page,col);

        for(int i=0;i<line_len;i++){
            oled_print_char(f,text[start+i]);
        }

        start += line_len;
        page += 2; // next line
    }
}

// ================= MAIN =================
int main(int argc,char *argv[]){
    if(argc<2){
        printf("Usage: %s \"text\"\n",argv[0]);
        return 1;
    }

    int f=open_i2c();

    oled_init(f);
    oled_clear(f);

    oled_print_text(f,argv[1]);

    close(f);
    return 0;
}