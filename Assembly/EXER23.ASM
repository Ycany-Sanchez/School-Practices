; Filename: EXER23.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 9/12/25
; Description: This assembly language program asks user to input a character
; and determines if it is letter A, then displays appropriate message.

.MODEL small
.STACK 100h

.DATA
    ; Input prompt
    inputPrompt DB 'Enter a character: $'
    
    ; Success message
    yesMessage DB 13,10,'Yes, you have entered letter A.$'
    
    ; Failure message parts
    noMessage1 DB 13,10,'No, you have not entered letter A. You entered character $'
    noMessage2 DB '.$'
    
    ; Variable to store input character
    inputChar DB ?

.CODE
ProgramStart:
    ; Initialize data segment
    mov ax, @data
    mov ds, ax
    
    ; Display input prompt
    mov ah, 09h                     ; DOS display string function
    mov dx, OFFSET inputPrompt
    int 21h
    
    ; Read character from user
    mov ah, 01h                     ; DOS read character function
    int 21h                         ; Character is returned in AL
    mov inputChar, al               ; Store the input character
    
    ; Compare input character with 'A'
    cmp al, 'A'                     ; Compare AL with ASCII value of 'A' (65)
    je IsLetterA                    ; Jump if equal to IsLetterA label
    
    ; If not letter A, display "No" message
NotLetterA:
    mov ah, 09h                     ; Display first part of "No" message
    mov dx, OFFSET noMessage1
    int 21h
    
    mov ah, 02h                     ; Display the character user entered
    mov dl, inputChar
    int 21h
    
    mov ah, 09h                     ; Display period at the end
    mov dx, OFFSET noMessage2
    int 21h
    
    jmp ExitProgram                 ; Jump to exit
    
    ; If letter A, display "Yes" message
IsLetterA:
    mov ah, 09h                     ; Display "Yes" message
    mov dx, OFFSET yesMessage
    int 21h
    
ExitProgram:
    ; Exit program
    mov ah, 4ch                     ; DOS terminate program function
    int 21h                         ; Terminate program

END ProgramStart