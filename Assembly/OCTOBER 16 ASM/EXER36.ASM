; Filename: EXER36.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 10/16/25
; Description: This program prints the numbers 1 to 10 vertically using a loop.


.MODEL SMALL
.STACK 200h
.DATA

; No data required

.CODE
MAIN PROC
    mov ax,@data
    mov ds,ax

    ; Print numbers 1 to 10 vertically
    mov cx,10      ; loop count
    mov bx,1       ; current number

print_loop:
    cmp bx,10
    jne print_single

    ; Print '10' (two characters)
    mov dl,'1'
    mov ah,2
    int 21h
    mov dl,'0'
    mov ah,2
    int 21h
    jmp print_newline

print_single:

    mov al,bl
    add al,'0'
    mov dl,al
    mov ah,2
    int 21h

print_newline:
    mov dl,13      ; Carriage return
    mov ah,2
    int 21h
    mov dl,10      ; Line feed
    mov ah,2
    int 21h

    mov dl,13      ; Carriage return
    mov ah,2
    int 21h
    mov dl,10      ; Line feed
    mov ah,2
    int 21h

    inc bx
    loop print_loop

    mov ah,4Ch
    mov al,0
    int 21h

MAIN ENDP
END MAIN


