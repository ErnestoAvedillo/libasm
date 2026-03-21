%include "libasm.inc"
extern malloc
section .text
    global ft_strdup
ft_strdup:
    ; Input: RDI = pointer to null-terminated string
    ; Output: RAX = pointer to newly allocated string (caller must free)
    push rdi                ; Save original pointer on stack
    call ft_strlen          ; Get length of input string
    inc rax                 ; Include space for null terminator
    mov rdi, rax            ; Set RDI to length for allocation
    call malloc wrt ..plt   ; Allocate memory using PLT (Position Independent)
    test rax, rax           ; Check if malloc returned NULL
    jz .error               ; If NULL, jump to error handling
    pop rdi                 ; Restore original pointer to RDI
    mov rsi, rdi            ; Save allocated pointer in RSI
    mov rdi, rax            ; Set RDI to allocated pointer for copying
    call ft_strcpy          ; Copy string from RDI to RSI
    ret
.error:
    xor rax, rax            ; Return NULL on error
    ret