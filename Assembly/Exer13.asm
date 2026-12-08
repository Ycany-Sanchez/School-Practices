; Filename: Exer13.asm
; Calendar August red sunday blue saturday
; Name: Ycany Ashra T. Sanchez
; Date: August 24, 2025

.model small
.stack 100h
.data

;hard code map

cal_title db '                              AUGUST 2025$'
line      db '+--------+--------+----------+-----------+----------+--------+----------+$'
days      db '| SUNDAY | MONDAY | TUESDAY  | WEDNESDAY | THURSDAY | FRIDAY | SATURDAY |$'
week1_pt1 db '|        |        |          |           |          |    $'
week1_pt2 db '   |     $'
week2_pt1 db '|    $'
week2_pt2 db '   |    4   |     5    |     6     |     7    |    8   |     $'
week2_pt3 db '    |$'
week3_pt1 db '|   $'
week3_pt2 db '   |   11   |    12    |     13    |     14   |    15  |     $'
week3_pt3 db '   |$'
week4_pt1 db '|   $'
week4_pt2 db '   |   18   |    19    |     20    |     21   |    22  |     $'
week4_pt3 db '   |$'
week5_pt1 db '|   $'
week5_pt2 db '   |   25   |    26    |     27    |     28   |    29  |     $'
week5_pt3 db '   |$'
week6_pt1 db '|   $'
week6_pt2 db '   |        |          |           |          |        |          |$'

.code
main proc
    ; clear screen 
    mov ax, 0003h
    int 10h

    mov ax, @data
    mov ds, ax

    ;title
    mov dx, offset cal_title
    call print_string
    call newline

    ;line
    mov dx, offset line
    call print_string
    call newline

    ;days
    mov dx, offset days
    call print_string
    call newline

    ;line
    mov dx, offset line
    call print_string
    call newline

    ;week 1
    mov dx, offset week1_pt1
    call print_string
    mov ah, 02h
    mov dl, '1'
    int 21h

    mov dx, offset week1_pt2
    call print_string
    mov al, '2'
    mov bl, 09h          
    call print_colored_char

    mov ah, 02h
    mov dl, ' '
    int 21h
    mov dl, ' '
    int 21h
    mov dl, ' '
    int 21h
    mov dl, ' '
    int 21h
    mov dl, '|'
    int 21h
    call newline

    ;week 2
    mov dx, offset week2_pt1
    call print_string
    mov al, '3'
    mov bl, 0Ch        
    call print_colored_char

    mov dx, offset week2_pt2
    call print_string
    mov al, '9'
    mov bl, 09h        
    call print_colored_char
    mov dx, offset week2_pt3
    call print_string
    call newline

    ;week 3
    mov dx, offset week3_pt1
    call print_string
    mov al, '1'
    mov bl, 0Ch          
    call print_colored_char
    mov al, '0'
    mov bl, 0Ch         
    call print_colored_char

    mov dx, offset week3_pt2
    call print_string
    mov al, '1'
    mov bl, 09h
    call print_colored_char
    mov al, '6'
    mov bl, 09h       
    call print_colored_char
    mov dx, offset week3_pt3
    call print_string
    call newline

    ;week 4
    mov dx, offset week4_pt1
    call print_string
    mov al, '1'
    mov bl, 0Ch          
    call print_colored_char
    mov al, '7'
    mov bl, 0Ch          
    call print_colored_char

    mov dx, offset week4_pt2
    call print_string
    mov al, '2'
    mov bl, 09h        
    call print_colored_char
    mov al, '3'
    mov bl, 09h          
    call print_colored_char

    mov dx, offset week4_pt3
    call print_string
    call newline

    ;week 5
    mov dx, offset week5_pt1
    call print_string
    mov al, '2'
    mov bl, 0Ch          
    call print_colored_char
    mov al, '4'
    mov bl, 0Ch          
    call print_colored_char

    mov dx, offset week5_pt2
    call print_string
    mov al, '3'
    mov bl, 09h          
    call print_colored_char
    mov al, '0'
    mov bl, 09h          
    call print_colored_char


    mov dx, offset week5_pt3
    call print_string
    call newline

    ; print week6 with colors
    mov dx, offset week6_pt1
    call print_string
    mov al, '3'
    mov bl, 0Ch          

    call print_colored_char
    mov al, '1'
    mov bl, 0Ch         
    call print_colored_char
    mov dx, offset week6_pt2
    call print_string
    call newline


    mov dx, offset line
    call print_string
    call newline


    mov ah,4Ch
    int 21h
main endp


print_string proc
    mov si, dx
.next_char:
    mov al, [si]
    cmp al, '$'
    je .done
    mov ah, 02h
    mov dl, al
    int 21h
    inc si
    jmp .next_char
.done:
    ret
print_string endp

print_colored_char proc
    push ax
    push bx
    push cx
    push dx
    
    mov ah, 09h        
    mov cx, 1          
    int 10h            
    
    ;forward cursor
    mov ah, 03h    
    mov bh, 0      
    int 10h        
    
    inc dl
    mov ah, 02h ; Set cursor position
    int 10h
    
    pop dx
    pop cx
    pop bx
    pop ax
    ret
print_colored_char endp

newline proc
    mov ah,02h
    mov dl,0Dh
    int 21h
    mov dl,0Ah
    int 21h
    ret
newline endp

end main