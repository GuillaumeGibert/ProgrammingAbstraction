section .data
	a dq 7
	b dq 5
	
section .text
	global _start
	
_start:
	mov rax, [a] ; Load a into register RAX
	add rax, [b] ; Add b to RAX
	
	mov rdi, rax ; Use result as exit status
	mov rax, 60 ; Linux syscall: exit
	syscall