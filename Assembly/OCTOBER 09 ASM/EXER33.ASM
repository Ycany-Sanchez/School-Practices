; Filename: EXER33.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 10/09/25
; Description: Less than or equal to or greater than 5


.model small
.stack 100h
.data
    msg1 db 'Enter a number (0-9): $'
    msgEqual db 0Dh,0Ah,'The number is equal to 5.$'
    msgLess db 0Dh,0Ah,'The number is less than 5.$'
    msgGreater db 0Dh,0Ah,'The number is greater than 5.$'
    newline db 0Dh,0Ah,'$'
    num db ?

.code
start:
    mov ax, @data
    mov ds, ax

    ; Prompt for input
    mov ah, 09h
    lea dx, msg1
    int 21h

    ; Read one character (digit)
    mov ah, 01h
    int 21h
    sub al, '0'     
    mov num, al

    ; Compare with 5
    cmp num, 5
    je equal_to_5
    jl less_than_5
    jg greater_than_5

equal_to_5:
    mov ah, 09h
    lea dx, msgEqual
    int 21h
    jmp done

less_than_5:
    mov ah, 09h
    lea dx, msgLess
    int 21h
    jmp done

greater_than_5:
    mov ah, 09h
    lea dx, msgGreater
    int 21h

done:
    ; Newline before exit
    mov ah, 09h
    lea dx, newline
    int 21h

    ; Exit program
    mov ax, 4C00h
    int 21h

end start