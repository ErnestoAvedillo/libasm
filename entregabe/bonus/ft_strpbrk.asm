section .text
    global ft_strpbrk
ft_strpbrk:
    ; Input: RDI = pointer to string to search (haystack)
    ;        RSI = pointer to string target chars (accept)
    ; Output: RAX = pointer to first occurrence in string of any char in accept, or NULL if none found

    xor rax, rax          ; Clear RAX (result)
    push rbx              ; Save original string pointer on stack
    push r12              ; Save original accept pointer on stack
    mov rax, rdi          ; RAX will be used to iterate through the string to search (haystack)
    mov rbx, rsi          ; RBX will be used to iterate through the target chars (accept)
    .first_loop:
        cmp byte [rax], 0   ; Check if we reached the end of the haystack string
        je .not_found        ; If we reached the end, jump to not found
        .second_loop:
            mov r12b, byte [rax] ; Load current char from haystack into R12
            cmp byte [rbx], r12b  ; Compare current char in accept with current char in haystack
            je .found          ; If we found a match, jump to found
            inc rbx             ; Move to next char in accept
            cmp byte [rbx], 0   ; Check if we reached the end of the accept string
            jne .second_loop    ; If we haven't reached the end, continue checking
        inc rax             ; Move to next char in haystack
        cmp byte [rax], 0   ; Check if we reached the end of the haystack string
        jne .first_loop     ; If we haven't reached the end, repeat the process
        mov rax, rdi          ; Reset RAX to the start of haystack for the next iteration
        jmp .first_loop     ; Repeat the process for the next char in haystack
.not_found:
    xor rax, rax          ; Set RAX to NULL (not found)
.found:
    pop r12               ; Restore original accept pointer
    pop rbx               ; Restore original string pointer
    ret