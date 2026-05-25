ENTRY(_start)


MEMORY {
    RAM (rwx) : ORIGIN = 0x80000000, LENGTH = 128M
}

SECTIONS {
    . = 0x80000000;
    .text : {
        *(.text.start) /* this is only to ensure that _start is at first.*/
        *(.text*)
    } > RAM


    .rodata : { *(.rodata*) } > RAM
    .data : { *(.data*) } > RAM
    .bss : {
        __bss_start = .;
        *(.bss*)
        __bss_end = .;
    } > RAM
    __stack_top = ORIGIN(RAM) + LENGTH(RAM);
}
