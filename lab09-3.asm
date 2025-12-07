%include "in_out.asm"

SECTION .text
global _start

; Программа выводит аргументы командной строки

_start:
    pop ecx        ; ECX = argc
    mov ebx, ecx

print_loop:
    cmp ecx, 0
    je done

    pop eax        ; адрес строки
    call sprintLF

    dec ecx
    jmp print_loop

done:
    call quit
