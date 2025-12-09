; ---------------------------------------------------------------------------
; Task 2b – Program Plan
; ---------------------------------------------------------------------------
; 1. Allocate a static array of 100 integers in the .bss section.
; 2. Populate the array with values 1 through 100 using an index-controlled loop.
; 3. Traverse the array to compute the cumulative sum of all elements.
; 4. Store the computed sum in a dedicated variable and output it using print_int.
; ---------------------------------------------------------------------------
; Implementation Summary
; ---------------------------------------------------------------------------
; Array Allocation:
;   array resd 100 reserves storage for 100 double-word integers.
;
; Initialization:
;   A loop sequence writes the values 1–100 into array[i] using (array + edi*4).
;
; Summation:
;   A second traversal iteratively adds array[i] to EAX, storing the final sum
;   in the variable sum.
;
; Output:
;   The program prints the initialized array (in two lines) and the computed sum.
; ---------------------------------------------------------------------------

%include "asm_io.inc"

section .bss
    array resd 100            ; Storage for 100 integers
    sum   resd 1              ; Accumulator for computed sum

section .data
    init_msg   db "Initializing the array with numbers 1 to 100...", 0
    array_msg  db "The array has been initialized with the following elements:", 0
    sum_msg    db "The sum of the array is: ", 0
    newline    db 10, 0

section .text
    global asm_main

asm_main:
    ; --- Announce initialization phase ---
    mov eax, init_msg
    call print_string
    mov eax, newline
    call print_string

    ; --- Populate array with 1..100 ---
    xor edi, edi                  ; Index = 0
    mov ecx, 100                  ; Loop count
init_loop:
    mov eax, edi
    add eax, 1                    ; Value = index + 1
    mov [array + edi*4], eax      ; Write to array
    inc edi
    loop init_loop

    ; --- Print array initialization message ---
    mov eax, array_msg
    call print_string
    mov eax, newline
    call print_string

    ; --- Print elements (first 50) ---
    xor edi, edi
    mov ecx, 50
print_first_half:
    mov eax, [array + edi*4]
    call print_int
    mov eax, 32                   ; Space
    call print_char
    inc edi
    loop print_first_half

    mov eax, newline
    call print_string

    ; --- Print elements (remaining 50) ---
    mov ecx, 50
print_second_half:
    mov eax, [array + edi*4]
    call print_int
    mov eax, 32
    call print_char
    inc edi
    loop print_second_half

    mov eax, newline
    call print_string

    ; --- Compute sum of array elements ---
    xor eax, eax                  ; Accumulator = 0
    xor edi, edi                  ; Reset index
    mov ecx, 100
sum_loop:
    add eax, [array + edi*4]
    inc edi
    loop sum_loop
    mov [sum], eax

    ; --- Output final sum ---
    mov eax, sum_msg
    call print_string
    mov eax, [sum]
    call print_int
    mov eax, newline
    call print_string

    ; --- Program termination ---
    mov eax, 0
    ret
