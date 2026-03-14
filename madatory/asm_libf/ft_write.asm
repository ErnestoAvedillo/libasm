section .text
    global ft_write

ft_write:
    ; Input: RDI = file descriptor, RSI = buffer pointer, RDX = number of bytes to write
    ; Output: RAX = number of bytes written or -1 on error
    mov rax, 1          ; system call number for sys_write
    syscall             ; invoke operating system to do the write
    ret