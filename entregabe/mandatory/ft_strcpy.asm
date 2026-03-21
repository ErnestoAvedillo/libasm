section .text
    global ft_strcpy

ft_strcpy:
    ; Input: RDI = destination string, 
    ;        RSI = source string
    ; Output: RAX = pointer to destination string
    mov rax, rdi          ; Save destination pointer in RAX
  .loop:
    mov cl, byte [rsi]  ; Copy byte from source to destination
    mov byte [rdi], cl  ; Copy byte from source to destination
    cmp byte [rsi], 0           ; Check if we reached the null terminator
    je .done                    ; If yes, we're done
    inc rdi
    inc rsi
    jmp .loop                   ; Repeat for next byte
  .done:
    ret