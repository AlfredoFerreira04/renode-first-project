.syntax unified
.cpu cortex-m4
.thumb

.global reset_handler

/* Define the Vector Table */
.section .isr_vector, "a"
.align 2
    .word 0x20020000    /* 1. Initial Stack Pointer (End of 128KB RAM: 0x20000000 + 128K) */
    .word reset_handler /* 2. Reset Vector (Where the PC jumps at power on) */

/* Define the Execution Code */
.section .text
.thumb_func
reset_handler:
    /* Jump straight to your C++ main function */
    bl main
    
_infinite_loop:
    b _infinite_loop
