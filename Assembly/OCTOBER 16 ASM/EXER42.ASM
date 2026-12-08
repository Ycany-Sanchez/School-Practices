; Filename: EXER42.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 10/16/25
; Description: This program asks the user to input a 5-digit number,


.MODEL SMALL
.STACK 200h
.DATA

    prompt DB 'Enter a 5-digit number: $'
    output_msg DB 'You entered: $'
    newline DB 13,10,'$'  ; Carriage return and line feed
    num DB 5 dup(?) ; buffer for 5-digit number

.CODE
MAIN PROC

    ; Initialize data segment
    mov ax,@data
    mov ds,ax

    ; Prompt user for a 5-digit number
    lea dx,prompt
    mov ah,9
    int 21h

    ; Read 5 characters from user
    mov si, 0   ; SI = index = 0 (points to first element of array)

.read_loop:
    mov ah,1    ; DOS function to read a character from keyboard
    int 21h     ; Wait for user to press a key
                ; The ASCII value of the key is returned in AL

    cmp al,0Dh  ; Check if the key pressed is Enter (ASCII 13)
    je .done    ; If yes, jump to done (allow early exit)

    mov num[si], al ; Store the character (digit) in the array num[]
    inc si          ; Move to the next index
    cmp si, 5      ; Have we read 5 characters?
    jl .read_loop  ; If not, read another character

.done:
    ; Display newline
    lea dx,newline
    mov ah,9
    int 21h
    
    ; Display the output message
    lea dx,output_msg
    mov ah,9
    int 21h

    ; Display the entered number
    mov cx,5  ; Set counter to 5
    mov si,0  ; Reset index to 0

.display_loop:
    mov dl, num[si] ; Load the character from num[] into DL
    mov ah,2        ; DOS function to display a character in DL
    int 21h         ; Display the character

    inc si          ; Move to the next index
    loop .display_loop ; Repeat for all 5 characters

    ; Exit program
    mov ax,4C00h
    int 21h

MAIN ENDP
END MAIN



