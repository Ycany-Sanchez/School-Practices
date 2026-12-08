; Filename: EXER17.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 9/12/25
; Description: This assembly language program will get character input and
; display back character input.

.MODEL small
.STACK 200h

.DATA
    inputChar db ?                      ; db means define byte or reserve 1 byte of memory
                                        ; variable to store the input character
                                        ; ? means don't assign an initial value to inputChar
    inputMsg db 'Enter a character: $'
    outputMsg db 13,10,'You entered: $' ; Added newline for better formatting
    newLine db 13,10,'$'                ; Separate newline string

.CODE
Main:
    ; Initialize the data segment
    mov ax, @data
    mov ds, ax
    
    ; Display the input prompt message
    mov dx, offset inputMsg
    mov ah, 09h                         ; DOS function 09h - display string
    int 21h                             ; Call DOS interrupt
    
    ; Read a character from the keyboard
    mov ah, 01h                         ; DOS function 01h - read character with echo
    int 21h                             ; Call DOS interrupt
    mov inputChar, al                   ; Store the character in inputChar variable
    
    ; Display the output message
    mov dx, offset outputMsg
    mov ah, 09h                         ; DOS function 09h - display string
    int 21h                             ; Call DOS interrupt
    
    ; Display the character back
    mov dl, inputChar                   ; Load the character to DL register
    mov ah, 02h                         ; DOS function 02h - display single character
    int 21h                             ; Call DOS interrupt
    
    ; Add final newline for clean output
    mov dx, offset newLine
    mov ah, 09h
    int 21h
    
    ; Exit program
    mov ax, 4C00h                       ; DOS function 4Ch - terminate program
    int 21h                             ; Call DOS interrupt

END Main