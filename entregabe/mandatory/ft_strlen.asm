section .text
    global ft_strlen

ft_strlen:
    ; Input: RDI = pointer to string
    ; Output: RAX = length of string

    xor rax, rax          ; Clear RAX (length)
.loop:
    cmp byte [rdi + rax], 0 ; Check for null terminator
    je .done               ; If zero, we're done
    inc rax                ; Otherwise, increment length
    jmp .loop              ; Repeat
.done:
    ret