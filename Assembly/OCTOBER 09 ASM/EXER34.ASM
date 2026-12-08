; Filename: EXER34.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 10/09/25
; Description: Display which of the two inputted numbers is bigger, smaller, or if they are equal

.model small
.stack 100h
.data
    msg1 db 'Enter first number (0-9): $'
    msg2 db 0Dh,0Ah,'Enter second number (0-9): $'
    msgEqual db 0Dh,0Ah,'The two numbers are equal.$'
    msgFirstSmall db 0Dh,0Ah,'The first number is smaller.$'
    msgSecondSmall db 0Dh,0Ah,'The second number is smaller.$'
    msgFirstBig db 0Dh,0Ah,'The first number is bigger.$'
    msgSecondBig db 0Dh,0Ah,'The second number is bigger.$'
    newline db 0Dh,0Ah,'$'
    num1 db ?
    num2 db ?

.code
start:
    mov ax, @data
    mov ds, ax

    ; Prompt for first number
    mov ah, 09h
    lea dx, msg1
    int 21h
    call read_number
    mov num1, al

    ; Prompt for second number
    mov ah, 09h
    lea dx, msg2
    int 21h
    call read_number
    mov num2, al

    ; Compare two numbers
    mov al, num1
    cmp al, num2
    je equal

    jl first_smaller
    jg first_bigger

equal:
    mov ah, 09h
    lea dx, msgEqual
    int 21h
    jmp done

first_smaller:
    mov ah, 09h
    lea dx, msgFirstSmall
    int 21h

    mov ah, 09h
    lea dx, msgSecondBig
    int 21h
    jmp done

first_bigger:
    mov ah, 09h
    lea dx, msgFirstBig
    int 21h

    mov ah, 09h
    lea dx, msgSecondSmall
    int 21h
    jmp done

done:
    mov ah, 09h
    lea dx, newline
    int 21h

    mov ax, 4C00h
    int 21h

; Procedure to read single-digit number
read_number proc
    mov ah, 01h
    int 21h
    sub al, '0'
    ret
read_number endp

end start

