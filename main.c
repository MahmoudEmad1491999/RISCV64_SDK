#include <stdint.h>
#define UART0_BASE   0x10000000UL
#define UART_THR     (*(volatile uint8_t *)(UART0_BASE + 0))
#define UART_IER     (*(volatile uint8_t *)(UART0_BASE + 1))
#define UART_FCR     (*(volatile uint8_t *)(UART0_BASE + 2))
#define UART_LCR     (*(volatile uint8_t *)(UART0_BASE + 3))
#define UART_LSR     (*(volatile uint8_t *)(UART0_BASE + 5))
#define UART_DLL     (*(volatile uint8_t *)(UART0_BASE + 0))  // when DLAB=1
#define UART_DLM     (*(volatile uint8_t *)(UART0_BASE + 1))  // when DLAB=1

void uart_init(void) {
    UART_IER = 0x00;          // disable interrupts
    UART_LCR = 0x80;          // enable DLAB (baud rate divisor mode)
    UART_DLL = 0x03;          // baud divisor low  (38400 baud)
    UART_DLM = 0x00;          // baud divisor high
    UART_LCR = 0x03;          // 8 bits, no parity, 1 stop — DLAB off
    UART_FCR = 0xC7;          // enable+clear FIFO, 14-byte threshold
    UART_IER = 0x01;          // enable RX interrupt (optional)
}

void uart_putc(char c) {
    while (!(UART_LSR & (1 << 5)))
        ;
    UART_THR = c;
}

void uart_puts(const char *s) {
    while (*s) uart_putc(*s++);
}

int main(void) {
    uart_init();
    uart_puts("Hello from bare metal RISC-V!\r\n");
    while (1) {}
}
