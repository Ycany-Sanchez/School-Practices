; Filename: EXER40.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 10/16/25
; Description: This program simulates a simple ATM menu system using a loop and procedures.

.MODEL SMALL
.STACK 200h
.DATA
    menu_str  DB 'CIT-U ATM',13,10,'$'
    menu_body DB 13,10,'a. Balance Inquiry',13,10,'b. Deposit',13,10,'c. Withdrawal',13,10,'d. Bills Payment',13,10,'e. Exit',13,10,'$'
    prompt    DB 'Enter choice: $'
    newline   DB 13,10,'$'
    invalid   DB 'INVALID INPUT!$'
    bal_msg   DB 'Balance Inquiry$'
    dep_msg   DB 'Deposit$'
    wdl_msg   DB 'Withdrawal$'
    bill_msg  DB 'Bills Payment$'
    exit_msg  DB 'Exit. Thank you!$'

.CODE
PrintMsg PROC
    push dx

    ; print leading newline
    lea dx,newline
    mov ah,9
    int 21h
    int 21h

    pop dx
    mov ah,9
    int 21h     ; print string at DX

    lea dx,newline
    mov ah,9
    int 21h
    int 21h
    int 21h

    ret
PrintMsg ENDP

MAIN PROC
    mov ax,@data
    mov ds,ax

menu_loop:
    ; Display menu header and body
    lea dx,menu_str
    mov ah,9
    int 21h

    lea dx,menu_body
    mov ah,9
    int 21h

    ; Print a newline for better formatting
    lea dx,newline
    mov ah,9
    int 21h

    ; Display prompt
    lea dx,prompt
    mov ah,9
    int 21h

    mov ah, 01h
    int 21h

    ; Normalize input to lowercase to handle both 'A' and 'a', etc.
    cmp al,'A'
    jb .check_choice  ; If it's not a letter, skip conversion
    cmp al,'Z'
    ja .check_choice
    or al, 20h        ; Convert uppercase ASCII to lowercase

    ; Print a newline after the user's input for clean formatting.
    lea dx, newline
    mov ah, 9
    int 21h

.check_choice:
    cmp al,'a'
    je .do_a
    cmp al,'b'
    je .do_b
    cmp al,'c'
    je .do_c
    cmp al,'d'
    je .do_d
    cmp al,'e'
    je .do_e

    ; If no match was found, the input is invalid.
.invalid:
    lea dx,newline
    mov ah,9
    int 21h
    int 21h
    lea dx,invalid
    mov ah,9
    int 21h
    lea dx,newline
    mov ah,9
    int 21h
    int 21h
    int 21h
    jmp menu_loop

.do_a:
    lea dx,bal_msg
    call PrintMsg
    jmp menu_loop

.do_b:
    lea dx,dep_msg
    call PrintMsg
    jmp menu_loop

.do_c:
    lea dx,wdl_msg
    call PrintMsg
    jmp menu_loop

.do_d:
    lea dx,bill_msg
    call PrintMsg
    jmp menu_loop

.do_e:
    lea dx,exit_msg
    call PrintMsg
    
    ; Exit the program
    mov ah,4Ch
    mov al,0
    int 21h

MAIN ENDP
END MAIN
