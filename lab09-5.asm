%include "in_out.asm"

SECTION .data
msg_in:  db "Введите x: ",0
msg_out: db "f(x) = ",0

SECTION .bss
x:    resb 80
res:  resd 1

SECTION .text
global _start

_start:
    ; ввод x
    mov eax, msg_in
    call sprint

    mov ecx, x
    mov edx, 80
    call sread

    mov eax, x
    call atoi      ; eax = x

    ; вызов подпрограммы f(x)
    call _f        ; eax = f(x)

    mov [res], eax

    mov eax, msg_out
    call sprint

    mov eax, [res]
    call iprintLF

    call quit

; f(x) = 3x - 7
_f:
    mov ebx, 3
    mul ebx        ; eax = 3x
    sub eax, 7     ; eax = 3x - 7
    ret
