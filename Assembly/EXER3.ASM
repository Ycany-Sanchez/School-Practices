; Filename: Exer3.asm
; Displaying numbers starting from 1 to 10 each numbers is separated with a space
; Name: Ycany Ashra T. Sanchez
; Date: August 15, 2025


.model small
.code
.stack 100
start: 

    ; 1
    mov ah, 02h
    mov cl, '1'
    mov dl, cl
    int 21h

    ; SPACE
    mov ah, 02h
    mov cl, ' '
    mov dl, cl
    int 21h

    ;2

    mov ah, 02h
    mov cl, '2'
    mov dl, cl
    int 21h
    
    ; SPACE

    mov ah, 02h
    mov cl, ' '
    mov dl, cl
    int 21h

    ;3 

    mov ah, 02h
    mov cl, '3'
    mov dl, cl
    int 21h

    ; SPACE

    mov ah, 02h
    mov cl, ' '
    mov dl, cl
    int 21h

    ;4

    mov ah, 02h
    mov cl, '4'
    mov dl, cl
    int 21h
     
    ;SPACE

    mov ah, 02h
    mov cl, ' '
    mov dl,cl
    int 21h

    ;5

    mov ah, 02h
    mov cl, '5'
    mov dl,cl 
    int 21h

    ; SPACE

    mov ah, 02h
    mov cl, ' '
    mov dl, cl
    int 21h
    
    ;6

    mov ah, 02h
    mov cl, '6'
    mov dl, cl
    int 21h
    
    ;SPACE

    mov ah, 02h
    mov cl, ' '
    mov dl, cl
    int 21h

    ;7

    mov ah, 02h
    mov cl, '7'
    mov dl,cl   
    int 21h

    ; SPACE

    mov ah, 02h
    mov cl, ' '
    mov dl, cl
    int 21h

    ;8

    mov ah, 02h
    mov cl, '8'
    mov dl, cl
    int 21h

    ;SPACE

    mov ah, 02h
    mov cl, ' '
    mov dl, cl
    int 21h 

    ;9

    mov ah, 02h
    mov cl, '9'
    mov dl,cl 
    int 21h

    ;SPACE

    mov ah, 02h
    mov cl, ' '
    mov dl,cl
    int 21h 

    ;1

    mov ah, 02h
    mov cl, '1'
    mov dl,cl 
    int 21h

    ;0

    mov ah, 02h
    mov cl, '0'
    mov dl,cl 
    int 21h


    int 27h
    end start