; Filename: EXER29.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 10/09/25
; Description: Adding two inputted numbers


.MODEL SMALL
.STACK 100h
.DATA
    num1 DB ?
    num2 DB ?
    sum DB ?
    msg1 DB 'Enter first number (0-9): $'
    msg2 DB 0DH, 0AH, 'Enter second number (0-9): $'
    msg3 DB 0DH, 0AH, 'The sum is: $'
 .CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    LEA DX, msg1
    MOV AH, 09H
    INT 21H

    MOV AH, 01H
    INT 21H
    SUB AL, '0'
    MOV num1, AL

    LEA DX, msg2
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    SUB AL, '0' 
    MOV num2, AL

    MOV AL, num1
    ADD AL, num2
    MOV sum, AL

    LEA DX, msg3
    MOV AH, 09H
    INT 21h

    ADD sum, '0'
    MOV DL, sum
    MOV AH, 02H
    INT 21H

    MOV AX, 4C00H
    INT 21H



MAIN ENDP
END MAIN
