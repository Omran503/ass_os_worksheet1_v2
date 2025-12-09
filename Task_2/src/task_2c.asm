; ---------------------------------------------------------------------------
; Task 2c — Conceptual Plan
; ---------------------------------------------------------------------------
; 1. Range Input:
;    Prompt the user for a starting and ending index defining a subrange.
;
; 2. Range Validation:
;    Confirm that both indices fall within the bounds of the array (1–100)  
;    and that start_index ≤ end_index.
;
; 3. Range Summation:
;    Convert the user-supplied 1-based indices to 0-based form and iterate
;    through the specified subrange, accumulating the total.
;
; 4. Output:
;    Print the validated range and the computed sum.  
;    For invalid bounds, issue a descriptive error message.

; ---------------------------------------------------------------------------
; Implementation Summary
; ---------------------------------------------------------------------------
; • Array Initialization:
;   Identical to Task 2b — array is populated with values 1 through 100.
;
; • Input Acquisition:
;   The program requests start_index and end_index and stores both in memory.
;
; • Validation Logic:
;   Ensures 1 ≤ start_index ≤ end_index ≤ 100.  
;   Any violation triggers the invalid-range handler.
;
; • Summation Mechanism:
;   Uses a loop to sum elements between the validated indices.  
;   Index conversion (1-based → 0-based) is performed before iteration.
;
; • Output Stage:
;   Prints the specified range and the resulting sum. Otherwise, emits an error.
;
; ---------------------------------------------------------------------------
; Compilation and Execution
; ---------------------------------------------------------------------------
;     nasm -f elf task2c.asm -o task2c.o
;     nasm -f elf -d ELF_TYPE asm_io.asm -o asm_io.o
;     gcc -m32 driver.c task2c.o asm_io.o -o task2c
; ---------------------------------------------------------------------------

%include "asm_io.inc"

section .bss
    array       resd 100
    sum         resd 1
    start_index resd 1
    end_index   resd 1

section .data
    init_msg            db "Initializing the array with numbers 1 to 100...", 0
    range_msg           db "Enter the range to sum (start and end indices, 1-100):", 0
    invalid_range_msg   db "Error: Invalid range. Please ensure 1 <= start <= end <= 100.", 0
    range_specified_msg db "The specified range is: ", 0
    to_msg              db " to ", 0
    range_sum_msg       db "The sum of the specified range is: ", 0
    newline             db 10, 0

section .text
    global asm_main

asm_main:
    ; --- Initialize array with 1..100 ---
    mov eax, init_msg
    call print_string
    mov eax, newline
    call print_string

    xor edi, edi
    mov ecx, 100
init_loop:
    mov eax, edi
    add eax, 1
    mov [array + edi*4], eax
    inc edi
    loop init_loop

    ; --- Read range specification ---
    mov eax, range_msg
    call print_string
    mov eax, newline
    call print_string

    call read_int
    mov [start_index], eax

    call read_int
    mov [end_index], eax

    ; --- Validate range (1 ≤ start ≤ end ≤ 100) ---
    mov eax, [start_index]
    cmp eax, 1
    jl invalid_range
    cmp eax, 100
    jg invalid_range

    mov ebx, [end_index]
    cmp ebx, eax
    jl invalid_range
    cmp ebx, 100
    jg invalid_range

    ; --- Print confirmed range ---
    mov eax, range_specified_msg
    call print_string
    mov eax, [start_index]
    call print_int
    mov eax, to_msg
    call print_string
    mov eax, [end_index]
    call print_int
    mov eax, newline
    call print_string

    ; --- Compute sum in the validated range ---
    xor eax, eax
    mov ecx, [start_index]
    dec ecx
    mov ebx, [end_index]
    dec ebx
sum_range_loop:
    add eax, [array + ecx*4]
    inc ecx
    cmp ecx, ebx
    jg end_sum_loop
    jmp sum_range_loop

end_sum_loop:
    mov [sum], eax

    ; --- Output summation result ---
    mov eax, range_sum_msg
    call print_string
    mov eax, [sum]
    call print_int
    mov eax, newline
    call print_string
    jmp end_program

invalid_range:
    mov eax, invalid_range_msg
    call print_string
    mov eax, newline
    call print_string

end_program:
    mov eax, 0
    ret
