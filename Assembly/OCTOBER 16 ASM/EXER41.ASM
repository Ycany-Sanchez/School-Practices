; Filename: EXER41.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 10/16/25
; Description: This program adds two 2-digit BCD numbers input by the user and displays the result.


.MODEL SMALL
.STACK 200h
.DATA
    msg1   DB 13, 10, "Enter first number: $"
    msg2   DB 13, 10, "Enter second number: $"
    result DB 13, 10, "The result is: $"

.CODE
MAIN PROC
    ; Initialize Data Segment
    mov ax, @data
    mov ds, ax

    ; --- Get First Number ---
    mov dx, offset msg1
    mov ah, 09h
    int 21h

    ; Read tens digit
    mov ah, 01h
    int 21h
    sub al, 30h  ; Convert ASCII '0'-'9' to numeric 0-9
    mov bl, al
    rol bl, 4    ; Move to high nibble (e.g., 5 -> 50h)

    ; Read units digit
    mov ah, 01h
    int 21h
    sub al, 30h
    add bl, al   ; Combine with low nibble (e.g., 50h + 3 -> 53h)

    ; --- Get Second Number ---
    mov dx, offset msg2
    mov ah, 09h
    int 21h

    ; Read tens digit
    mov ah, 01h
    int 21h
    sub al, 30h
    mov cl, al
    rol cl, 4

    ; Read units digit
    mov ah, 01h
    int 21h
    sub al, 30h
    add cl, al

    ; --- Perform BCD Addition ---
    xor bh, bh   ; Clear BH, which will hold the hundreds digit.
    mov al, bl   ; DAA instruction works on the AL register
    add al, cl   ; Perform binary addition
    daa          ; Decimal Adjust after Addition
    
    ; Check for a carry out of the 2-digit sum.
    jnc skip_carry ; If Carry Flag is not set, the sum is < 100.
    inc bh         ; If Carry Flag is set, increment the hundreds digit.
skip_carry:
    
    mov bl, al   ; Store the final 2-digit part of the BCD result in BL.

    ; --- Display the Result ---
    mov dx, offset result
    mov ah, 09h
    int 21h

    ; Check if the hundreds digit is 0. If so, don't print it.
    cmp bh, 0
    je print_tens_digit ; If BH is 0, jump past the hundreds digit printing.

    ; This code only runs if the result is >= 100
    mov dl, bh   ; Move the hundreds digit (1) to DL
    add dl, 30h  ; Convert to ASCII
    mov ah, 02h
    int 21h

print_tens_digit:
    ; Display the Tens Digit
    mov al, bl   ; Use AL for manipulation
    and al, 0f0h ; Isolate the tens digit (e.g., 98h -> 90h)
    ror al, 4    ; Rotate to low nibble (e.g., 90h -> 09h)
    add al, 30h  ; Convert to ASCII
    mov dl, al
    mov ah, 02h
    int 21h

    ; Display the Units Digit
    mov al, bl   ; Retrieve the two-digit result again
    and al, 0fh  ; Isolate the units digit (e.g., 98h -> 08h)
    add al, 30h  ; Convert to ASCII
    mov dl, al
    mov ah, 02h
    int 21h

    ; Terminate program
    mov ah, 4Ch
    int 21h

MAIN ENDP
END MAIN