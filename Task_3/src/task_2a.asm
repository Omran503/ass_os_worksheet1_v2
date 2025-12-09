%include "asm_io.inc"

section .bss
    name  resb 50                 ; User name buffer (max 49 chars + null)
    count resd 1                  ; Repetition count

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

    ; --- Validate repetition count: 50 ≤ count ≤ 100 ---
    mov eax, [count]
    cmp eax, 50
    jl invalid_input
    cmp eax, 100
    jg invalid_input

    ; --- Emit welcome message 'count' times ---
    mov ecx, [count]
print_loop:
    push ecx                      ; Preserve loop counter

    mov eax, welcome_msg          ; Output prefix
    call print_string

    mov eax, name                 ; Output user-provided name
    call print_string

    mov eax, newline              ; Newline for readability
    call print_string

    pop ecx                       ; Restore loop counter
    loop print_loop

    jmp end_program

; --- Handle invalid count input ---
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
; Reads a line of text (terminated by newline) into the buffer at EAX.
; Input is truncated at 49 characters to prevent buffer overflow.
; ---------------------------------------------------------------------------
read_string:
    enter 0, 0
    pusha

    mov esi, eax                  ; ESI points to destination buffer
read_char_loop:
    call read_char
    cmp al, 10                    ; Stop on newline
    je end_read_string
    mov [esi], al
    inc esi
    cmp esi, name + 49            ; Enforce upper bound
    je end_read_string
    jmp read_char_loop

end_read_string:
    mov byte [esi], 0             ; Null-terminate
    popa
    leave
    ret
