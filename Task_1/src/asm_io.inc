    extern  read_int, print_int, print_string
    extern  read_char, print_char, print_nl
    extern  sub_dump_regs, sub_dump_mem, sub_dump_math, sub_dump_stack

; Macro: dump_regs
; Purpose: Invokes the register-dump routine for diagnostic inspection.
%macro dump_regs 1
    push    dword %1
    call    sub_dump_regs
%endmacro

; Macro: dump_mem
; Purpose: Outputs a memory region for analysis.
; Parameters: (label, start_address, paragraph_count)
%macro dump_mem 3
    push    dword %1
    push    dword %2
    push    dword %3
    call    sub_dump_mem
%endmacro

; Macro: dump_math
; Purpose: Evaluates and reports intermediate mathematical state.
%macro dump_math 1
    push    dword %1
    call    sub_dump_math
%endmacro

; Macro: dump_stack
; Purpose: Displays stack contents for debugging and verification.
; Parameters: (value1, value2, value3)
%macro dump_stack 3
    push    dword %3
    push    dword %2
    push    dword %1
    call    sub_dump_stack
%endmacro
