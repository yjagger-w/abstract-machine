#include <am.h>

#define UART_TX_ADDR 0x10000008U

void putch(char ch) {
  *(volatile unsigned char *)UART_TX_ADDR = (unsigned char)ch;
}
