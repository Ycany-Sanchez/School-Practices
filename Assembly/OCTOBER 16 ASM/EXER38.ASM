; Filename: EXER38.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 10/16/25
; Description: This program prompts the user to enter a number from 1 to 8.

.MODEL SMALL
.STACK 200h
.DATA
    numbers DB 'Enter a number from 1 to 8: $'
    error_msg  DB 13, 10, 'Error: Number out of range!$'
    newline    DB 13, 10, '$'

.CODE
MAIN PROC
    ; Initialize data segment
    mov ax, @data
    mov ds, ax

read_input:
    ; Prompt user to enter a number
    lea dx, numbers
    mov ah, 9
    int 21h

    ; Read a single character from the keyboard.
    ; The function waits for a key press, echoes it, and returns the ASCII value in AL.
    mov ah, 01h
    int 21h

    ; --- Validation ---
    ; Immediately check if the input character is within the valid range ('1' to '8').
    cmp al, '1'
    jb .print_error   ; If below '1', it's an error.
    cmp al, '8'
    ja .print_error   ; If above '8', it's an error.

    ; --- Input is Valid ---

    ; Save the valid input in AX before it gets corrupted.
    push ax

    ; Display newline
    lea dx, newline
    mov ah, 9
    int 21h

    ; Restore the original, valid input.
    pop ax

    ; Convert the ASCII character ('1'-'8') to its numeric value (1-8).
    sub al, '0'

    ; Set up the loop. The number entered (now in AL) will be the loop count.
    xor ch, ch          ; Clear the upper byte of CX to ensure CX = CL
    mov cl, al          ; Set the loop counter (CX) to the user's number.

    ; Initialize the number to be printed. We will start at 1.
    mov bh, 1

    lea dx, newline
    mov ah, 9
    int 21h

print_loop:
    ; Convert the current number in BH to its ASCII character for printing.
    mov dl, bh
    add dl, '0'
    mov ah, 2           ; Use DOS function to print a single character.
    int 21h

    ; Print a space after the number.
    mov dl, ' '
    mov ah, 2
    int 21h

    inc bh              ; Increment the number to be printed for the next iteration.
    loop print_loop     ; Decrement CX and jump to print_loop if CX is not zero.

    ; Exit the program successfully.
    mov ah, 4Ch
    mov al, 0
    int 21h

.print_error:
    ; Display newline
    lea dx, newline
    mov ah, 9
    int 21h

    ; Display the error message.
    lea dx, error_msg
    mov ah, 9
    int 21h

    ; Print an extra newline for spacing before prompting the user again.
    lea dx, newline
    mov ah, 9
    int 21h
    lea dx, newline
    mov ah, 9
    int 21h

    ; Go back to the beginning to ask for input again.
    jmp read_input

MAIN ENDP
END MAIN


