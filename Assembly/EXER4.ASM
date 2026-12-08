; Filename: EXER4.asm
; About me containing ID NUMBER, FIRST NAME, MIDDLE NAME, LAST NAME, COURSE AND YEAR AND SCHOOL
; Name: Ycany Ashra T. Sanchez
; Date: August 15, 2025


.model small
.code
.stack 100
start: ;START OF PROGRAM

    ;ABOUT ME TEXT
    mov ah, 02h
    mov cl, 'A'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'B'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'O'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'U'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'T'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, ' '
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'M'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'E'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 0Ah
    mov dl, cl
    int 21h



    ;START OF ID NUMBER
    ;I
    mov ah, 02h
    mov cl, 49h
    mov dl, cl
    int 21h

    ;D
    mov ah, 02h
    mov cl, 44h
    mov dl, cl
    int 21h

    ;SPACE
    mov ah, 02h
    mov cl, ' '
    mov dl,cl 
    int 21h

    ;N
    mov ah, 02h
    mov cl, 'N'
    mov dl,cl 
    int 21h

    ;u
    mov ah,02h
    mov cl, 'u'
    mov dl,cl
    int 21h

    ;m
    mov ah, 02h
    mov cl, 'm'
    mov dl,cl
    int 21h

    ;b
    mov ah, 02h
    mov cl, 'b'
    mov dl, cl
    int 21h

    ;e
    mov ah, 02h
    mov cl, 'e'
    mov dl, cl
    int 21h

    ;r
    mov ah, 02h
    mov cl, 'r'
    mov dl,cl
    int 21h

    mov dl, ':'
    int 21h

    ;SPACE
    mov ah, 02h
    mov cl, ' '
    mov dl,cl
    int 21h

  
    mov ah, 02h
    mov cl, '1'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, '8'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, '-'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, '1'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, '5'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, '3'
    mov dl, cl 
    int 21h

    mov ah, 02h
    mov cl, '4'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, '-'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, '7'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, '0'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, '1'
    mov dl, cl
    int 21h


    mov ah, 02h
    mov cl, 0Ah
    mov dl, cl
    int 21h

    ; END OF ID NUMBER


    ; START OF FIRST NAME 
    mov ah, 02h
    mov cl, 'F'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'i'
    mov dl, cl
    int 21h

    mov ah, 02h 
    mov cl, 'r'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 's'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 't'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, ' '
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'N'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'a'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'm'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'e'
    mov dl, cl
    int 21h


    mov ah, 02h
    mov cl, ':'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, ' '
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'Y'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'c'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'a'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'n'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'y'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, " "
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'A'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 's'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'h'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'r'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'a'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 0Ah
    mov dl, cl
    int 21h
    ;END OF FIRST NAME

    ;START OF MIDDLE NAME

    mov ah, 02h
    mov cl, "M"
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'i'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'd'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'd'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'l'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'e'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, ' '
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'N'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'a'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'm'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'e'
    mov dl, cl
    int 21h


    mov ah, 02h
    mov cl, ':'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, ' '
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'T'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'u'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'a'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'g'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'n'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'o'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'n'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 0Ah
    mov dl, cl
    int 21h
    
    ;END OF MIDDLE NAME
    ;START OF LAST NAME


    mov ah, 02h
    mov cl, 'L'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'a'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 's'
    mov dl, cl
    int 21h
    
    mov ah, 02h
    mov cl, 't'
    mov dl, cl
    int 21h
    
    mov ah, 02h
    mov cl, ' '
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'N'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'a'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'm'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, 'e'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, ':'
    mov dl, cl
    int 21h

    mov ah, 02h
    mov cl, ' '
    mov dl, cl
    int 21h

    ;started using shortcut

    mov dl, 'S'
    int 21h

    mov dl, 'a'
    int 21h

    mov dl, 'n'
    int 21h

    mov dl, 'c'
    int 21h

    mov dl, 'h' 
    int 21h

    mov dl, 'e'
    int 21h

    mov dl, 'z'
    int 21h

    mov dl, 0Ah
    int 21h

    ;END OF FAMILY NAME

    ;START OF COURSE AND YEAR

    mov dl, 'C'
    int 21h

    mov dl, 'o'
    int 21h

    mov dl, 'u'
    int 21h

    mov dl, 'r'
    int 21h

    mov dl, 's'
    int 21h

    mov dl, 'e'
    int 21h

    mov dl, ' '
    int 21h

    mov dl, 'a'
    int 21h

    mov dl, 'n'
    int 21h

    mov dl, 'd'
    int 21h

    mov dl, ' '
    int 21h

    mov dl, 'Y'
    int 21h

    mov dl, 'e'
    int 21h

    mov dl, 'a'
    int 21h

    mov dl, 'r'
    int 21h

    mov dl, ':'
    int 21h

    mov dl, ' '
    int 21h

    mov dl, "B"
    int 21h

    mov dl, 'a'
    int 21h

    mov dl, 'c'
    int 21h

    mov dl, 'h'
    int 21h

    mov dl, 'e'
    int 21h 

    mov dl, 'l'
    int 21h

    mov dl, 'o'
    int 21h

    mov dl, 'r'
    int 21h

    mov dl, ' '
    int 21h

    mov dl, 'o'
    int 21h

    mov dl, 'f'
    int 21h

    mov dl, ' '
    int 21h

    mov dl, 'S'
    int 21h

    mov dl, 'c'
    int 21h

    mov dl, 'i'
    int 21h

    mov dl, 'e'
    int 21h

    mov dl, 'n'
    int 21h

    mov dl, 'c'
    int 21h

    mov dl, 'e'
    int 21h

    mov dl, ' '
    int 21h
    
    mov dl, 'C'
    int 21h

    mov dl, 'o'
    int 21h

    mov dl, 'm'
    int 21h

    mov dl, 'p'
    int 21h

    mov dl, 'u'
    int 21h

    mov dl, 't'
    int 21h

    mov dl, 'e'
    int 21h

    mov dl, 'r'
    int 21h

    mov dl, ' '
    int 21h

    mov dl, 'S'
    int 21h

    mov dl, 'c'
    int 21h

    mov dl, 'i'
    int 21h

    mov dl, 'e'
    int 21h

    mov dl, 'n'
    int 21h

    mov dl, 'c'
    int 21h

    mov dl, 'e'
    int 21h

    mov dl, ' '
    int 21h

    mov dl, '2'
    int 21h

    mov dl, 0Ah
    int 21h

    ;END OF COURSE AND YEAR
    ;START OF SCHOOL 

    mov dl, 'S'
    int 21h

    mov dl, 'c'
    int 21h

    mov dl, 'h'
    int 21h

    mov dl, 'o'
    int 21h

    mov dl, 'o'
    int 21h

    mov dl, 'l'
    int 21h

    mov dl, ':'
    int 21h

    mov dl, ' '
    int 21h

    mov dl, 'C'
    int 21h

    mov dl, 'e'
    int 21h

    mov dl, 'b'
    int 21h

    mov dl, 'u'
    int 21h

    mov dl, ' '
    int 21h

    mov dl, 'I'
    int 21h

    mov dl, 'n'
    int 21h

    mov dl, 's'
    int 21h

    mov dl, 't'
    int 21h

    mov dl, 'i'
    int 21h

    mov dl, 't'
    int 21h

    mov dl, 'u'
    int 21h

    mov dl, 't'
    int 21h

    mov dl, 'e'
    int 21h

    mov dl, ' '
    int 21h

    mov dl, 'o'
    int 21h

    mov dl, 'f'
    int 21h

    mov dl, ' '
    int 21h

    mov dl, 'T'
    int 21h

    mov dl, 'e'
    int 21h

    mov dl, 'c'
    int 21h

    mov dl, 'n'
    int 21h

    mov dl, 'o'
    int 21h

    mov dl, 'l'
    int 21h

    mov dl, 'o'
    int 21h

    mov dl, 'g'
    int 21h

    mov dl, 'y'
    int 21h

    mov dl, ' '
    int 21h

    mov dl, '-'
    int 21h

    mov dl, ' '
    int 21h

    mov dl, 'U'
    int 21h

    mov dl, 'n'
    int 21h

    mov dl, 'i'
    int 21h

    mov dl, 'v'
    int 21h

    mov dl, 'e'
    int 21h

    mov dl, 'r'
    int 21h

    mov dl, 's'
    int 21h

    mov dl, 'i'
    int 21h

    mov dl, 't'
    int 21h

    mov dl, 'y'
    int 21h

    ;END OF SCHOOL














int 27h
end start ; END OF PROGRAM
