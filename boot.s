/* Bootloader (GNU Assembler) */

/* Constants for the multiboot header */

.set ALIGN,     1<<0 # align loaded modules on page boundaries
.set MEMINFO,   1<<1 # provide memory map
.set FLAGS,     ALIGN | MEMINFO # multiboot 'flag' field
.set MAGIC,     0x1BADB002 # magic number that leads the bootloader to find the header
.set CHECKSUM,  -(MAGIC + FLAGS) # checksum of above, to prove we are multiboot

/*
Declare a multiboot header that marks the program as a kernel.
Magic values, find these in the multiboot standard.
The bootloader will search for this signature in the first 8 KiB of the kernel file
*/
.section .multiboot
.align 4
.long MAGIC
.long FLAGS
.long CHECKSUM

/* 
Stack pointer register definition
This is done by creating a symbol at bottom, allocating 16 KiB and then creating another symbol at the top.
The stack grows downwards on x86
*/
.section .bss
.align 16
stack_bottom:
.skip 16384 # 16 KiB
stack_top:

/*
_start is the entrypoint to the kernel and the bootloader will jump to this location after kernel has been loaded
*/
.section .text
.global _start
.type _start, @function
_start:
    # Now we are in protected mode, everything is pretty much disabled

    # setting up the stack by pointing esp register to top (cuz it grows downwards)
    mov $stack_top, %esp

    # entering the high level kernel
    call kernel_main

    # nothing to do, put computer in loop
    cli
1: hlt
    jmp 1b

/* 
setting the size of the _start symbol to the current location '.' minus its start
*/
.size _start, . - _start

/*
Compile using 
$ i686-elf-as boot.s -o boot.o
*/