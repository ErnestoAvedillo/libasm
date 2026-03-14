section .text
    global ft_strcmp

ft_strcmp:
    ; Input: RDI = pointer to first string, RSI = pointer to second string
    ; Output: RAX = 0 if strings are equal, difference if different
.loop:
    movzx rax, byte [rdi]       ; Load byte from first string (zero-extended to 64-bit)
    movzx rcx, byte [rsi]       ; Load byte from second string (zero-extended to 64-bit)
    cmp al, cl                  ; Compare the bytes
    jne .done                   ; If different, exit loop
    test al, al                 ; Check if we reached null terminator
    je .done                   ; If not null, strings are different --> out
    inc rdi                     ; Move to next character in first string
    inc rsi                     ; Move to next character in second string
    jmp .loop
.done:
    ; Calculate difference: first_char - second_char
    movzx rax, byte [rdi]
    movzx rcx, byte [rsi]
    sub rax, rcx
    ret