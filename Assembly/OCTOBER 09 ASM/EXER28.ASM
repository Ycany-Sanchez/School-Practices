; Filename: EXER28.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 10/09/25
; Description: This assembly language program will get 3 string inputs and display back the 3 strings on separate lines.

.MODEL SMALL
.STACK 100h
.DATA
 inputString1 DB 50 DUP('$') 
 inputString2 DB 50 DUP('$')
 inputString3 DB 50 DUP('$')
 promptString1 DB 'Enter first string: $'
 promptString2 DB 'Enter second string: $'
 promptString3 DB 'Enter third string: $'
 outputString1 DB 'You entered first string: $'
 outputString2 DB 'You entered second string: $'
 outputString3 DB 'You entered third string: $'
 .CODE
MAIN PROC
 MOV AX, @DATA
 MOV DS, AX
 LEA DX, promptString1
 MOV AH, 09h 
 INT 21h
 LEA DX, inputString1
 MOV AH, 0Ah 
 INT 21h
 
mov ah,02h
mov cl,0Ah 
mov dl,cl
int 21h

 LEA DX, promptString2
 MOV AH, 09h 
 INT 21h

 LEA DX, inputString2
 MOV AH, 0Ah 
 INT 21h

mov ah,02h
mov cl,0Ah 
mov dl,cl
int 21h

 LEA DX, promptString3
 MOV AH, 09h 
 INT 21h

 LEA DX, inputString3
 MOV AH, 0Ah 
 INT 21h

mov ah,02h
mov cl,0Ah 
mov dl,cl
int 21h

 LEA DX, outputString1
 MOV AH, 09h 
 INT 21h

 LEA DX, inputString1 + 2 
 MOV AH, 09h 
 INT 21h

mov ah,02h
mov cl,0Ah 
mov dl,cl
int 21h

 LEA DX, outputString2
 MOV AH, 09h 
 INT 21h

 LEA DX, inputString2 + 2 
 MOV AH, 09h 
 INT 21h

 mov ah,02h
mov cl,0Ah 
mov dl,cl
int 21h

 LEA DX, outputString3
 MOV AH, 09h 
 INT 21h

 LEA DX, inputString3 + 2 
 MOV AH, 09h 
 INT 21h


 MOV AX, 4C00h 
 INT 21h

MAIN ENDP
END MAIN
