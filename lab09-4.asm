%include "in_out.asm"

SECTION .data
msg: db "Результат: ",0

SECTION .text
global _start

_start:
    ; вычисление (3 + 2) * 4 + 5
    mov eax, 3
    add eax, 2       ; eax = 5
    mov ebx, 4
    mul ebx          ; eax = 20
    add eax, 5       ; eax = 25

    mov ebx, eax     ; сохраним результат

    mov eax, msg
    call sprint

    mov eax, ebx
    call iprintLF

    call quit
