SECTION .data
msg1:    db "Hello, ",0
msg1Len: equ $ - msg1

msg2:    db "world!",10,0
msg2Len: equ $ - msg2

SECTION .text
global _start

_start:
    ; write msg1
    mov eax, 4          ; sys_write
    mov ebx, 1          ; stdout
    mov ecx, msg1       ; addr
    mov edx, msg1Len    ; len
    int 0x80

    ; write msg2
    mov eax, 4
    mov ebx, 1
    mov ecx, msg2
    mov edx, msg2Len
    int 0x80

    ; exit
    mov eax, 1          ; sys_exit
    mov ebx, 0
    int 0x80
