section .text
    global ft_read

ft_read:
    ; Input: RDI = file descriptor, RSI = buffer pointer, RDX = number of bytes to read
    ; Output: RAX = number of bytes read or -1 on error
    mov rax, 0          ; system call number for sys_read
    syscall
    ret
