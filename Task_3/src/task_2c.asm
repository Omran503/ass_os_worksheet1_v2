; ---------------------------------------------------------------------------
; Task 2c — Program Plan
; ---------------------------------------------------------------------------
; 1. Range Acquisition:
;    The program requests two integers from the user representing the start
;    and end indices of a subrange to be summed.
;
; 2. Range Validation:
;    Both indices must fall within the inclusive bounds [1, 100].
;    Additionally, start_index must not exceed end_index.
;
; 3. Range Summation:
;    Using the validated indices, the program iterates through the specified
;    segment of the array and accumulates the sum. Since the array is
;    zero-indexed, the user’s 1-based indices are adjusted accordingly.
;
; 4. Output:
;    The selected range and the computed sum are printed. If validation fails,
;    a descriptive error message is displayed.
; ---------------------------------------------------------------------------
; Implementation Summary
; ---------------------------------------------------------------------------
; • Array Initialization:
;     Identical to Task 2b; the array is populated with values 1 through 100.
;
; • Input Handling:
;     The program reads start_index and end_index and stores both in memory.
;
; • Validation Logic:
;     Ensures 1 ≤ start ≤ end ≤ 100 before any computation proceeds.
;
; • Summation Loop:
;     Iterates over array[start_index–1 ... end_index–1] and accumulates
;     the total in EAX, storing the final result in sum.
;
; • Error Handling:
;     Invalid ranges trigger an explicit error message and bypass computation.
; ---------------------------------------------------------------------------
; Compilation Instructions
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
    ; --- Initialize array ---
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

    ; --- Request range input ---
    mov eax, range_msg
    call print_string
    mov eax, newline
    call print_string

    call read_int
    mov [start_index], eax

    call read_int
    mov [end_index], eax

    ; --- Validate 1 ≤ start ≤ end ≤ 100 ---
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

    ; --- Output verified range ---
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

    ; --- Compute range sum ---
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

    ; --- Output the result ---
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
