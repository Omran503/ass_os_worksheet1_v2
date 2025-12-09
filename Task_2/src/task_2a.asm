; ---------------------------------------------------------------------------
; Program Objective
; ---------------------------------------------------------------------------
; This program:
; 1. Prompts the user for their name.
; 2. Requests an integer specifying how many times to print a welcome message.
; 3. Validates the integer (must be within [50, 100]).
; 4. Prints "Welcome, <name>" the specified number of times.
; 5. Outputs an error message if the integer is outside the valid range.
; ---------------------------------------------------------------------------

%include "asm_io.inc"

section .bss
    name  resb 50                  ; Buffer for user-supplied name
    count resd 1                   ; Repetition count

section .data
    prompt_name  db "Enter your name: ", 0
    prompt_count db "Enter the number of times to print the welcome message: ", 0
    welcome_msg  db "Welcome, ", 0
    newline      db 10, 0
    error_msg    db "Error: Number must be between 50 and 100.", 0

section .text
    global asm_main

asm_main:
    ; --- Acquire user name ---
    mov eax, prompt_name
    call print_string
    mov eax, name
    call read_string

    ; --- Acquire repetition count ---
    mov eax, prompt_count
    call print_string
    call read_int
    mov [count], eax

    ; --- Validate range: 50 ≤ count ≤ 100 ---
    mov eax, [count]
    cmp eax, 50
    jl invalid_input
    cmp eax, 100
    jg invalid_input

    ; --- Emit welcome message 'count' times ---
    mov ecx, [count]
print_loop:
    push ecx

    mov eax, welcome_msg
    call print_string

    mov eax, name
    call print_string

    mov eax, newline
    call print_string

    pop ecx
    loop print_loop
    jmp end_program

; --- Handler for invalid numeric input ---
invalid_input:
    mov eax, error_msg
    call print_string
    mov eax, newline
    call print_string

end_program:
    mov eax, 0
    ret

; ---------------------------------------------------------------------------
; read_string
; Reads a line of text (terminated by newline) into a buffer whose address is
; passed in EAX. Input is truncated at 49 characters to prevent overflow.
; ---------------------------------------------------------------------------
read_string:
    enter 0, 0
    pusha

    mov esi, eax                 ; Destination buffer pointer
read_char_loop:
    call read_char
    cmp al, 10                   ; Stop on newline
    je end_read_string
    mov [esi], al
    inc esi
    cmp esi, name + 49           ; Enforce buffer limit
    je end_read_string
    jmp read_char_loop

end_read_string:
    mov byte [esi], 0            ; Null-terminate
    popa
    leave
    ret
