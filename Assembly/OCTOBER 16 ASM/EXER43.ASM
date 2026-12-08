; Filename: EXER43.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 10/16/25
; Description: good morning, afternoon, evening menu program with procedures

.MODEL SMALL
.STACK 200h
.DATA

    menuTitle db 0Dh,0Ah, 'Greetings',0Dh,0Ah,      \
                'Main Menu',0Dh,0Ah,                \
                '1. Good Morning',0Dh,0Ah,          \
                '2. Good Afternoon',0Dh,0Ah,        \
                '3. Good Evening',0Dh,0Ah,          \
                '4. Exit Program',0Dh,0Ah,          \
                'Enter choice: $'

    aft    db 0Dh,0Ah, 'Good Afternoon!$'
    morn      db 0Dh,0Ah, 'Good Morning!$'
    eve      db 0Dh,0Ah, 'Good Evening!$'
    inv      db 0Dh,0Ah, 'Invalid choice. Please try again.$'
    exit         db 0Dh,0Ah, 'Thank you! Program will now exit.$'
    newline         db 0Dh,0Ah,'$'

.CODE
MAIN PROC
    mov ax,@data
    mov ds,ax

MainMenu:
    ; Display Main Menu
    mov ah,09h
    lea dx,menuTitle
    int 21h

    ; Get user choice
    mov ah,01h
    int 21h
    mov bl,al      ; Store choice in BL

    ; Display newline for spacing
    mov ah,02h
    mov dl,0Dh
    int 21h
    mov dl,0Ah
    int 21h

    ; Process user choice
    cmp bl,'1'
    je  CallMorning
    cmp bl,'2'
    je  CallAfternoon
    cmp bl,'3'
    je  CallEvening
    cmp bl,'4'
    je  CallExit
    jmp InvalidChoice

; Call Procedures
CallMorning:
    call GoodMorning
    jmp MainMenu

CallAfternoon:
    call GoodAfternoon
    jmp MainMenu

CallEvening:
    call GoodEvening
    jmp MainMenu

CallExit:
    call ExitProgram

InvalidChoice:
    call InvalidMsg
    jmp MainMenu

MAIN ENDP

GoodMorning PROC
    lea dx,morn
    mov ah,09h
    int 21h
    lea dx,newline
    mov ah,09h
    int 21h
    int 21h
    ret
GoodMorning ENDP

GoodAfternoon PROC
    lea dx,aft
    mov ah,09h
    int 21h
    lea dx,newline
    mov ah,09h
    int 21h
    int 21h
    ret
GoodAfternoon ENDP

GoodEvening PROC
    lea dx,eve
    mov ah,09h
    int 21h
    lea dx,newline
    mov ah,09h
    int 21h
    int 21h
    ret
GoodEvening ENDP

ExitProgram PROC
    lea dx,exit
    mov ah,09h
    int 21h
    lea dx,newline
    mov ah,09h
    int 21h
    int 21h

    mov ah,4Ch
    mov al,00h
    int 21h
ExitProgram ENDP

InvalidMsg PROC
    lea dx,inv
    mov ah,09h
    int 21h
    lea dx,newline
    mov ah,09h
    int 21h
    int 21h
    ret
InvalidMsg ENDP

END MAIN

