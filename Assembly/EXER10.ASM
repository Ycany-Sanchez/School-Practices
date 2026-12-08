; Filename: Exer10.asm
; Green duck blue blink eyes
; Name: Ycany Ashra T. Sanchez
; Date: August 22, 2025

.model small
.stack 100h

.data
    ; Duck pattern layout
    ; 0 = blank, 1 = green , 2 = orange, 3 = black, 4 = blue flash
    duck_pattern db 0,0,0,0,0,0,0,0,0,0,0,0,0,0
                 db 0,0,0,0,1,1,1,1,0,0,0,0,0,0
                 db 0,0,0,1,1,1,1,1,1,0,0,0,0,0
                 db 0,0,0,2,1,4,1,1,1,0,0,0,0,0
                 db 0,2,2,2,1,1,1,1,1,0,0,0,0,0
                 db 0,0,2,2,2,1,1,1,0,0,0,0,0,0
                 db 0,0,0,0,1,1,1,0,1,1,1,0,1,0
                 db 0,0,0,1,1,1,1,1,1,1,1,3,1,0
                 db 0,0,1,1,1,1,3,1,1,1,3,1,1,0
                 db 0,0,1,1,1,1,1,3,3,3,1,1,1,0
                 db 0,0,1,1,1,1,1,1,1,1,1,1,1,0
                 db 0,0,0,1,1,1,1,1,1,1,1,1,0,0
                 db 0,0,0,0,1,1,1,1,1,1,1,0,0,0

.code
main proc
    mov ax, @data
    mov ds, ax

    ; clear screen
    mov ax, 0003h
    int 10h

    mov si, 0    ; pattern index
    mov dh, 5    ; start row

row_loop:
    mov dl, 35   ; start column
    call set_cursor
    mov di, 0    ; column counter

col_loop:
    mov al, duck_pattern[si] ; get pattern value
    inc si

    cmp al, 0
    je skip_draw
    cmp al, 1
    je green
    cmp al, 2
    je orange
    cmp al, 3
    je black
    cmp al, 4
    je blink_blue

green:
    mov al, ' '
    mov bl, 0A5h   
    jmp draw

orange:
    mov al, ' '
    mov bl, 66h    
    jmp draw

black:
    mov al, ' '
    mov bl, 00h    
    jmp draw

blink_blue:
    mov al, '0'
    mov bl, 8Bh    
    jmp draw

draw:
    call print_char

skip_draw:
    inc dl
    call set_cursor
    inc di
    cmp di, 14
    jl col_loop

    inc dh
    cmp dh, 18
    jl row_loop

    ; wait for key press
    mov ah, 1
    int 21h

    ; exit program
    mov ax, 4C00h
    int 21h
main endp


set_cursor proc
    mov ah, 02h
    int 10h
    ret
set_cursor endp


print_char proc
    mov ah, 09h
    mov bh, 0
    mov cx, 1
    int 10h
    ret
print_char endp

end main
