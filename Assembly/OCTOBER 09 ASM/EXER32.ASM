; Filename: EXER32.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 10/09/25
; Description: Dividing two inputted numbers

.model small
.stack 100h
.data
    msg1 db 'Enter first number (0-9): $'
    msg2 db 0Dh,0Ah,'Enter second number (1-9): $'
    resultMsg db 0Dh,0Ah,'The result is: $'
    num1 db ?
    num2 db ?
    result db ?
.code
start:

    mov ax, @data
    mov ds, ax

    mov ah, 09h
    lea dx, msg1
    int 21h

    call read_number
    mov num1, al

    mov ah, 09h
    lea dx, msg2
    int 21h

    call read_number
    mov num2, al

    cmp num2, 0
    je div_by_zero

    mov al, num1
    xor ah, ah 
    mov bl, num2
    div bl 
    mov result, al 

    mov ah, 09h
    lea dx, resultMsg
    int 21h

    call print_result

    mov ax, 4C00h
    int 21h
    div_by_zero:

    mov ah, 09h
    lea dx, msg2 
    int 21h
    ; Exit program
    mov ax, 4C00h
    int 21h

    read_number proc
    mov ah, 01h 
    int 21h
    sub al, '0' 
    ret
    read_number endp

    print_result proc
    add result, '0' 
    mov ah, 0Eh 
    mov al, result
    int 10h
    ret

print_result endp
end start

