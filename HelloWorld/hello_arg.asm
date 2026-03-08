; ----------------------------------------------------------------------------------------
; Writes "Hello, World" to the console using only system calls. Runs on 64-bit Linux only.
; To assemble and run:
;
;     nasm -felf64 hello.asm && ld hello.o && ./a.out
; ----------------------------------------------------------------------------------------

global    _start

_start:
	mov	rdi, [rsp]		; argc - number of arguments
	mov	rsi, [rsp + 8]		; argv[0] - program name
	cmp	rdi, 1			; check if argc is 1 (no arguments)
	jle	exit			; if yes, exit
	mov	rbx, [rsp + 16]		; get pointer to argv[1] (first argument)
loop:			
	cmp	byte [rbx], 0		; check if current character is null terminator
	je	exit			; if null, exit
	mov	rax, 1			; system call for write
	mov	rdi, 1			; file handle 1 is stdout
	mov	rsi, rbx		; address of current character
	mov	rdx, 1			; number of bytes
	syscall				; invoke operating system to do the write
	inc	rbx			; move to next character
	jmp	loop			; continue loop


exit:
  mov      rax, 60						; system call for exit
  xor      rdi, rdi						; exit code 0
  syscall									; invoke operating system to exit