; ---------------------------------------------------------------------------
; Task 2b — Program Plan
; ---------------------------------------------------------------------------
; 1. Array Allocation:
;    Reserve storage for 100 integers in the .bss segment.
;
; 2. Array Initialization:
;    Populate the array with sequential values from 1 to 100 using an indexed
;    loop. The address of element i is computed as (array + edi*4).
;
; 3. Summation Procedure:
;    Traverse the array and accumulate each element into EAX. Store the final
;    aggregated value in the variable 'sum'.
;
; 4. Output:
;    Display the initialization message, print all array elements in two
;    groups of 50 for readability, and output the computed sum using
;    print_string and print_int.
; ---------------------------------------------------------------------------
; Implementation Overview
; ---------------------------------------------------------------------------
; • array resd 100 reserves 100 doublewords for integer storage.
; • A loop writes values 1..100 into consecutive memory locations.
; • A second loop calculates the total sum and writes it to 'sum'.
; • The results are printed using provided output routines.
; ---------------------------------------------------------------------------

%include "asm_io.inc"

section .bss
    array resd 100               ; Storage for 100 integers
    sum   resd 1                 ; Holds the computed sum

section .data
    init_msg  db "Initializing the array with numbers 1 to 100...", 0
    array_msg db "The array has been initialized with the following elements:", 0
    sum_msg   db "The sum of the array is: ", 0
    newline   db 10, 0

section .text
    global asm_main

asm_main:
    ; --- Announce initialization ---
    mov eax, init_msg
    call print_string
    mov eax, newline
    call print_string

    ; --- Populate array with 1..100 ---
    xor edi, edi
    mov ecx, 100
init_loop:
    mov eax, edi
    add eax, 1
    mov [array + edi*4], eax
    inc edi
    loop init_loop

    ; --- Print array header ---
    mov eax, array_msg
    call print_string
    mov eax, newline
    call print_string

    ; --- Print first 50 elements ---
    xor edi, edi
    mov ecx, 50
print_first_half:
    mov eax, [array + edi*4]
    call print_int
    mov eax, 32
    call print_char
    inc edi
    loop print_first_half

    mov eax, newline
    call print_string

    ; --- Print remaining 50 elements ---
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
    xor eax, eax
    xor edi, edi
    mov ecx, 100
sum_loop:
    add eax, [array + edi*4]
    inc edi
    loop sum_loop
    mov [sum], eax

    ; --- Print summation result ---
    mov eax, sum_msg
    call print_string
    mov eax, [sum]
    call print_int
    mov eax, newline
    call print_string

    ; --- Terminate program ---
    mov eax, 0
    ret
