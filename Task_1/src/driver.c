/* 
 * Entry point for the C runtime. The function delegates execution to
 * the assembly-level main routine (asm_main), which adheres to the 
 * normal calling convention. The return value from asm_main is propagated 
 * as the program’s exit status.
 */
int __attribute__((cdecl)) asm_main(void);

int main() {
    int ret_status = asm_main();
    return ret_status;
}
