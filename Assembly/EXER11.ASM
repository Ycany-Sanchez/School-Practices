; Filename: Exer11.asm
; Among us red
; Name: Ycany Ashra T. Sanchez
; Date: August 22, 2025

.model small
.stack 100h

.data
    ; 0 = green, 1 = red, 2 = white, 3 = grey
    duck_pattern db 0,0,0,0,0,0,0,0,0,0,0,0,0,0
                 db 0,0,0,0,0,3,3,3,3,3,0,0,0,0
                 db 0,0,0,0,3,1,1,1,1,3,3,0,0,0
                 db 0,0,0,3,3,3,1,1,1,1,1,3,0,0
                 db 0,0,3,2,2,2,3,1,1,1,1,3,3,0
                 db 0,3,2,2,2,2,2,3,1,1,1,1,3,0
                 db 0,3,2,2,2,2,3,1,1,1,1,1,3,0
                 db 0,3,3,3,3,3,1,1,1,1,1,1,3,0
                 db 0,3,1,1,1,1,1,1,1,1,1,3,3,0
                 db 0,3,1,1,1,1,1,1,1,1,3,3,3,0
                 db 0,3,1,1,1,1,1,1,1,1,3,3,0,0
                 db 0,3,1,1,3,3,3,3,1,1,3,3,0,0
                 db 0,3,3,3,0,0,0,0,3,3,3,3,0,0
                 db 0,0,0,0,0,0,0,0,0,0,0,0,0,0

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
    mov dl, 10   ; start column
    call set_cursor
    mov di, 0    ; col counter

col_loop:
    mov al, duck_pattern[si] ; get value
    inc si

    cmp al, 0
    je green
    cmp al, 1
    je red
    cmp al, 2
    je orange
    cmp al, 3
    je gray
    cmp al, 4
    
    
    
green:
    mov al, ' '        ; block so it shows clearly
    mov bl, 20h        ; green background, black foreground
    jmp draw

red:
    mov al, ' '
    mov bl, 40h   ;      
    jmp draw

orange:
    mov al, ' '
    mov bl, 0F0h    
    jmp draw

gray:
    mov al, ' '
    mov bl, 080h 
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

    ; wait for key
    mov ah, 1
    int 21h

    ; exit
    mov ax, 4C00h
    int 21h
main endp

; position
set_cursor proc
    mov ah, 02h
    mov bh, 0
    int 10h
    ret
set_cursor endp

; character with color
print_char proc
    mov ah, 09h
    mov bh, 0
    mov cx, 1
    int 10h
    ret
print_char endp

end main