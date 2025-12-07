%include "in_out.asm"

SECTION .data
msg:    db "Введите x: ",0
result: db "Результат f(g(x)) = ",0

SECTION .bss
x:   resb 80
res: resd 1

SECTION .text
global _start

; g(x) = 2x + 3
; f(y) = 2y + 5

_start:
    ; ввод x
    mov eax, msg
    call sprint

    mov ecx, x
    mov edx, 80
    call sread

    mov eax, x
    call atoi          ; eax = x

    call _subcalcul    ; eax = g(x)
    call _calcul       ; eax = f(g(x))

    mov [res], eax

    mov eax, result
    call sprint

    mov eax, [res]
    call iprintLF

    call quit

; g(x) = 2x + 3
_subcalcul:
    mov ebx, 2
    mul ebx           ; eax = 2x
    add eax, 3        ; eax = 2x + 3
    ret

; f(y) = 2y + 5
_calcul:
    mov ebx, 2
    mul ebx           ; eax = 2y
    add eax, 5        ; eax = 2y + 5
    ret
