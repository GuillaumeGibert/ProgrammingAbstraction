section .data
    message db "Hello, World!", 10
    length equ $ - message

section .text
    global _start

_start:
    mov rax, 1          ; syscall: write
    mov rdi, 1          ; file descriptor: stdout
    mov rsi, message    ; address of message
    mov rdx, length     ; number of bytes
    syscall

    mov rax, 60         ; syscall: exit
    xor rdi, rdi        ; exit status 0
    syscall