%include "asm_io.inc"

segment .data
    integer1   dd 15                          ; First operand
    integer2   dd 6                           ; Second operand
    result_msg db "The result of the addition is: ", 0

segment .bss
    result     resd 1                         ; Storage for computed sum

segment .text
    global asm_main

asm_main:
    enter 0, 0
    pusha

    ; Perform integer addition
    mov eax, [integer1]                       ; Load first operand
    add eax, [integer2]                       ; Compute sum
    mov [result], eax                         ; Persist result in memory

    ; Output descriptive label
    mov eax, result_msg
    call print_string

    ; Output numerical result
    mov eax, [result]
    call print_int

    ; Emit newline for formatting
    mov eax, 10
    call print_char

    popa
    mov eax, 0                                ; Return status
    leave
    ret
