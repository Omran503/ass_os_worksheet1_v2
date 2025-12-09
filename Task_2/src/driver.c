/*
 * The C entry point delegates execution to an external assembly routine
 * (asm_main), which follows the cdecl calling convention. The integer
 * returned by asm_main is propagated as the program's exit status.
 */
int __attribute__((cdecl)) asm_main(void);

int main() {
    int ret_status = asm_main();
    return ret_status;
}
