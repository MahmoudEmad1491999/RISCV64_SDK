CC      = riscv64-unknown-elf-gcc
OBJCOPY = riscv64-unknown-elf-objcopy
CFLAGS  = -march=rv64imac -mabi=lp64 -O2 -ffreestanding -nostdlib -nostartfiles -mcmodel=medany

TARGET = kernel

all: $(TARGET).elf

$(TARGET).elf: startup.S main.c qemu_linker_riscv64.ld
	$(CC) $(CFLAGS) -T qemu_linker_riscv64.ld -o $@ startup.S main.c

clean:
	rm -f *.elf *.bin

run: $(TARGET).elf
	qemu-system-riscv64 \
	    -machine virt \
	    -cpu rv64 \
	    -bios none \
	    -kernel $(TARGET).elf \
	    -nographic

debug: $(TARGET).elf
	qemu-system-riscv64 \
	    -machine virt \
	    -cpu rv64 \
	    -bios none \
	    -kernel $(TARGET).elf \
	    -nographic \
	    -s -S   # opens GDB server on port 1234, paused
