; Filename: EXER37.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 10/16/25
; Description: This program prints the numbers 1 to 20 horizontally using a loop.

.MODEL SMALL
.STACK 200h
.DATA


.CODE
MAIN PROC

    mov ax,@data
    mov ds,ax

    ; Print numbers 1 to 20 horizontally with a space between each
    mov cx,20      ; loop count
    mov bx,1       ; current number (1..20)

print_loop:
    cmp bx,20
    je print_20

    cmp bx,10
    jl print_single

    ; Numbers 10..19: print '1' then unit digit
    mov dl,'1'
    mov ah,2
    int 21h

    mov al,bl       ; BL has 10..19
    sub al,10
    add al,'0'
    mov dl,al
    mov ah,2
    int 21h

    jmp print_space

print_single:
    ; Print single digit (1..9)
    mov al,bl
    add al,'0'
    mov dl,al
    mov ah,2
    int 21h
    jmp print_space

print_20:
    ; Print '20'
    mov dl,'2'
    mov ah,2
    int 21h
    mov dl,'0'
    mov ah,2
    int 21h

print_space:
    ; Print a space between numbers
    mov dl,' '
    mov ah,2
    int 21h

    inc bx
    loop print_loop

    mov dl,13
    mov ah,2
    int 21h
    mov dl,10
    mov ah,2
    int 21h

    mov ah,4Ch
    mov al,0
    int 21h

MAIN ENDP
END MAIN

