; Filename: EXER35.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 10/09/25
; Description: Calculator with Menu and Colorful Interface and with loop


.model small
.stack 100h
COLOR_DEFAULT   EQU 07h
COLOR_TITLE     EQU 4Fh
COLOR_ADD       EQU 6Fh
COLOR_SUB       EQU 2Fh
COLOR_MUL       EQU 3Fh
COLOR_DIV       EQU 5Fh
COLOR_EXIT      EQU 7Fh
COLOR_PROMPT    EQU 0Fh

.data
title_line  db 'THE CALCULATOR', 0Dh, 0Ah
            db 'Created by: YCANY ASHRA T. SANCHEZ', 0Dh, 0Ah
            db 'Date: 2025-10-09', 0Dh, 0Ah 
            db 0Dh, 0Ah, 'Main Menu', 0Dh, 0Ah, '$' 
choice_add  db 'a - Addition', 0Dh, 0Ah, '$'
choice_sub  db 's - Subtraction', 0Dh, 0Ah, '$'
choice_mul  db 'm - Multiplication', 0Dh, 0Ah, '$'
choice_div  db 'd - Division', 0Dh, 0Ah, '$'
choice_exit db 'e - Exit', 0Dh, 0Ah, '$'
prompt_choice db 'Enter your choice: $'
add_title   db 0Dh, 0Ah, 0Dh, 0Ah, 'Addition', 0Dh, 0Ah, '$'
sub_title   db 0Dh, 0Ah, 0Dh, 0Ah, 'Subtraction', 0Dh, 0Ah, '$'
mul_title   db 0Dh, 0Ah, 0Dh, 0Ah, 'Multiplication', 0Dh, 0Ah, '$'
div_title   db 0Dh, 0Ah, 0Dh, 0Ah, 'Division', 0Dh, 0Ah, '$'
exit_msg    db 0Dh, 0Ah, 0Dh, 0Ah, 'Exit Program', 0Dh, 0Ah, '$'
prompt1_add db 'Enter first addend: $'
prompt2_add db 0Dh, 0Ah, 'Enter second addend: $'
prompt1_sub db 'Enter minuend: $'
prompt2_sub db 0Dh, 0Ah, 'Enter subtrahend: $'
prompt1_mul db 'Enter multiplicand: $'
prompt2_mul db 0Dh, 0Ah, 'Enter multiplier: $'
prompt1_div db 'Enter dividend: $'
prompt2_div db 0Dh, 0Ah, 'Enter divisor: $'
res_sum     db 0Dh, 0Ah, 'Sum: $'
res_diff    db 0Dh, 0Ah, 'Difference: $'
res_prod    db 0Dh, 0Ah, 'Product: $'
res_quot    db 0Dh, 0Ah, 'Quotient: $'
err_div0    db 0Dh, 0Ah, 0Ah, 'Error: Division by zero!', 0Dh, 0Ah, '$'
wait_msg    db 0Dh, 0Ah, 0Ah, 'Press Enter to continue.$'
newline     db 0Dh, 0Ah, '$'
input_msg1_add db 0Dh, 0Ah, 'First addend is: $'
input_msg2_add db 0Dh, 0Ah, 'Second addend is: $'
input_msg1_sub db 0Dh, 0Ah, 'Minuend is: $'
input_msg2_sub db 0Dh, 0Ah, 'Subtrahend is: $'
input_msg1_mul db 0Dh, 0Ah, 'Multiplicand is: $'
input_msg2_mul db 0Dh, 0Ah, 'Multiplier is: $'
input_msg1_div db 0Dh, 0Ah, 'Dividend is: $'
input_msg2_div db 0Dh, 0Ah, 'Divisor is: $'
num1        db ?
num2        db ?
quotient    db ?
remainder   db ?

.code
start:
    mov ax, @data
    mov ds, ax
    call CLEAR_SCREEN
    mov bl, COLOR_DEFAULT
    call SET_DEFAULT_COLOR_BIOS
MAIN_LOOP:
    call CLEAR_SCREEN
    call DISPLAY_MENU
    mov ah, 08h
    int 21h
    mov bl, al
    cmp bl, 'e'
    jne CHECK_ADD
    jmp CALC_EXIT
CHECK_ADD:
    cmp bl, 'a'
    jne CHECK_SUB
    jmp ADD_OP
CHECK_SUB:
    cmp bl, 's'
    jne CHECK_MUL
    jmp SUB_OP
CHECK_MUL:
    cmp bl, 'm'
    jne CHECK_DIV
    jmp MUL_OP
CHECK_DIV:
    cmp bl, 'd'
    jne INVALID_CHOICE
    jmp DIV_OP
INVALID_CHOICE:
    call PRINT_CRLF
    jmp MAIN_LOOP
ADD_OP:
    mov bl, COLOR_ADD
    lea dx, add_title
    call PRINT_COLORED_STRING
    mov bl, COLOR_DEFAULT
    call SET_DEFAULT_COLOR_BIOS
    lea si, prompt1_add
    lea di, prompt2_add
    call GET_NUMBERS_FLOW
    lea si, input_msg1_add
    lea di, input_msg2_add
    call DISPLAY_INPUTS
    mov al, num1
    add al, num2    
    lea dx, res_sum
    call PRINT_STRING
    call DISPLAY_DIGIT_IN_AL_NO_CRLF
    jmp WAIT_AND_LOOP
SUB_OP:
    mov bl, COLOR_SUB
    lea dx, sub_title
    call PRINT_COLORED_STRING
    mov bl, COLOR_DEFAULT
    call SET_DEFAULT_COLOR_BIOS
    lea si, prompt1_sub
    lea di, prompt2_sub
    call GET_NUMBERS_FLOW
    lea si, input_msg1_sub
    lea di, input_msg2_sub
    call DISPLAY_INPUTS
    mov al, num1
    sub al, num2
    lea dx, res_diff
    call PRINT_STRING
    call DISPLAY_DIGIT_IN_AL_NO_CRLF
    jmp WAIT_AND_LOOP
MUL_OP:
    mov bl, COLOR_MUL
    lea dx, mul_title
    call PRINT_COLORED_STRING
    mov bl, COLOR_DEFAULT
    call SET_DEFAULT_COLOR_BIOS
    lea si, prompt1_mul
    lea di, prompt2_mul
    call GET_NUMBERS_FLOW
    lea si, input_msg1_mul
    lea di, input_msg2_mul
    call DISPLAY_INPUTS
    mov al, num1
    mov bl, num2
    mul bl
    lea dx, res_prod
    call PRINT_STRING
    call DISPLAY_DIGIT_IN_AL_NO_CRLF
    jmp WAIT_AND_LOOP
DIV_OP:
    mov bl, COLOR_DIV
    lea dx, div_title
    call PRINT_COLORED_STRING
    mov bl, COLOR_DEFAULT
    call SET_DEFAULT_COLOR_BIOS
    lea si, prompt1_div
    lea di, prompt2_div
    call GET_NUMBERS_FLOW
    lea si, input_msg1_div
    lea di, input_msg2_div
    call DISPLAY_INPUTS
    cmp num2, 0
    je DIVIDE_BY_ZERO
    mov al, num1
    mov ah, 0
    mov bl, num2
    div bl
    mov quotient, al
    mov remainder, ah
    lea dx, res_quot
    call PRINT_STRING
    mov al, quotient
    call DISPLAY_DIGIT_IN_AL_NO_CRLF
    jmp WAIT_AND_LOOP
DIVIDE_BY_ZERO:
    lea dx, err_div0
    call PRINT_STRING
    jmp WAIT_AND_LOOP
SET_DEFAULT_COLOR_BIOS proc
    push ax
    push bx
    mov ah, 0Bh
    mov bh, 01h
    int 10h
    pop bx
    pop ax
    ret
SET_DEFAULT_COLOR_BIOS endp
PRINT_STRING proc
    push ax
    mov ah, 09h
    int 21h
    pop ax
    ret
PRINT_STRING endp
PRINT_COLORED_STRING proc
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    mov si, dx
    mov bh, 0
.next_char:
    mov al, [si]
    cmp al, '$'
    je .done
    cmp al, 0Dh
    je .handle_cr
    cmp al, 0Ah
    je .handle_lf
    mov ah, 09h
    mov cx, 1
    int 10h
    mov ah, 03h
    mov bh, 0
    int 10h
    inc dl
    mov ah, 02h
    mov bh, 0
    int 10h
    jmp .next_inc
.handle_cr:
    mov ah, 03h
    mov bh, 0
    int 10h
    mov dl, 0
    mov ah, 02h
    mov bh, 0
    int 10h
    jmp .next_inc
.handle_lf:
    mov ah, 03h
    mov bh, 0
    int 10h
    inc dh
    mov ah, 02h
    mov bh, 0
    int 10h
    jmp .next_inc
.next_inc:
    inc si
    jmp .next_char
.done:
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
PRINT_COLORED_STRING endp
DISPLAY_MENU proc
    mov bl, COLOR_DEFAULT
    call SET_DEFAULT_COLOR_BIOS
    lea dx, title_line
    call PRINT_STRING
    lea dx, choice_add
    mov bl, COLOR_ADD
    call PRINT_COLORED_STRING
    lea dx, choice_sub
    mov bl, COLOR_SUB
    call PRINT_COLORED_STRING
    lea dx, choice_mul
    mov bl, COLOR_MUL
    call PRINT_COLORED_STRING
    lea dx, choice_div
    mov bl, COLOR_DIV
    call PRINT_COLORED_STRING
    lea dx, choice_exit
    mov bl, COLOR_EXIT
    call PRINT_COLORED_STRING
    lea dx, prompt_choice
    mov bl, COLOR_PROMPT
    call PRINT_COLORED_STRING
    mov bl, COLOR_DEFAULT
    call SET_DEFAULT_COLOR_BIOS
    ret
DISPLAY_MENU endp
GET_NUMBERS_FLOW proc
    push ax
    push dx
    push si
    push di
    mov dx, si
    call PRINT_STRING
    call READ_NUMBER
    mov num1, al
    mov dx, di
    call PRINT_STRING
    call READ_NUMBER
    mov num2, al
    pop di
    pop si
    pop dx
    pop ax
    ret
GET_NUMBERS_FLOW endp
DISPLAY_INPUTS proc
    push ax
    push dx
    push si
    push di
    mov dx, si
    call PRINT_STRING
    mov al, num1
    call DISPLAY_DIGIT_IN_AL_NO_CRLF
    mov dx, di
    call PRINT_STRING
    mov al, num2
    call DISPLAY_DIGIT_IN_AL_NO_CRLF
    pop di
    pop si
    pop dx
    pop ax
    ret
DISPLAY_INPUTS endp
READ_NUMBER proc
    push dx
    mov ah, 01h
    int 21h
    sub al, '0'
    pop dx
    ret
READ_NUMBER endp
DISPLAY_DIGIT_IN_AL_NO_CRLF proc
    push ax
    push dx
    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h
    pop dx
    pop ax
    ret
DISPLAY_DIGIT_IN_AL_NO_CRLF endp
PRINT_CRLF proc
    push ax
    push dx
    lea dx, newline
    call PRINT_STRING
    pop dx
    pop ax
    ret
PRINT_CRLF endp
CLEAR_SCREEN proc
    push ax
    push bx
    push cx
    push dx
    mov ah, 06h
    mov al, 00h
    mov bh, COLOR_DEFAULT
    mov ch, 00h
    mov cl, 00h
    mov dh, 18h
    mov dl, 4fh
    int 10h
    mov ah, 02h
    mov bh, 0
    mov dh, 0
    mov dl, 0
    int 10h
    pop dx
    pop cx
    pop bx
    pop ax
    ret
CLEAR_SCREEN endp
WAIT_AND_LOOP:
    mov bl, COLOR_DEFAULT
    call SET_DEFAULT_COLOR_BIOS
    lea dx, wait_msg
    call PRINT_STRING
    mov ah, 00h
    int 16h
    jmp MAIN_LOOP
CALC_EXIT:
    mov bl, COLOR_EXIT
    lea dx, exit_msg
    call PRINT_COLORED_STRING
    mov bl, COLOR_DEFAULT
    call SET_DEFAULT_COLOR_BIOS
    lea dx, wait_msg
    call PRINT_STRING
    mov ah, 00h
    int 16h
    call CLEAR_SCREEN
    mov ax, 4C00h
    int 21h
end start
