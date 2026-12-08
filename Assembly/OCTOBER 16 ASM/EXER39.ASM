; Filename: EXER39.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 10/16/25
; Description: This program repeatedly prompts the user to enter a single digit number.


.MODEL SMALL
.STACK 200h
.DATA
    prompt_msg    DB 'Enter a single digit number: $'
    thank_you_msg DB 13, 10, 'Thank you.$' ;
    newline       DB 13, 10, '$'

.CODE
MAIN PROC
    ; Initialize the Data Segment (DS) register
    mov ax, @data
    mov ds, ax

read_loop:
    ; Display the prompt message to the user
    lea dx, prompt_msg
    mov ah, 9
    int 21h

    mov ah, 01h
    int 21h

    ; Immediately check if the key pressed was '0'.
    cmp al, '0'
    je say_thanks   ; If it was '0', jump to the 'say_thanks' label.

    ; If the input was not '0', print a newline for spacing and loop again.
    lea dx, newline
    mov ah, 9
    int 21h
    int 21h ; Print a second newline for more space

    jmp read_loop   

say_thanks:
    ; Display newline
    lea dx, newline
    mov ah, 9
    int 21h
    ; Display the "Thank you." message.
    lea dx, thank_you_msg
    mov ah, 9
    int 21h

    mov ah, 4Ch
    mov al, 0
    int 21h

MAIN ENDP
END MAIN