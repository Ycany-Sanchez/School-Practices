; Filename: EXER25.ASM
; Programmer Name: YOUR FULLNAME HERE
; Date: DATE TODAY
; Description: This assembly language program creates an Automated Teller Machine (ATM)
; main menu screen and processes user selection.

.MODEL small
.STACK 200h

.DATA
    ; ATM Header
    header1 DB 'Cebu Institute of Technology - University',13,10,'$'
    header2 DB 'Automated Teller Machine',13,10,'$'
    header3 DB 'Main Menu',13,10,13,10,'$'
    
    ; Menu options
    option1 DB '1 Balance Inquiry',13,10,'$'
    option2 DB '2 Withdrawal',13,10,'$'
    option3 DB '3 Deposit',13,10,'$'
    option4 DB '4 Transfer',13,10,'$'
    option5 DB '5 Bills Payment',13,10,'$'
    option6 DB '6 Change Pin',13,10,'$'
    option7 DB '7 Exit',13,10,13,10,'$'
    
    ; Input prompt
    inputPrompt DB 'Enter number of your choice: $'
    
    ; Response messages
    choiceMsg1 DB 13,10,'You have chosen $'
    choiceMsg2 DB ' $'
    
    ; Transaction descriptions
    balanceInquiry DB 'Balance Inquiry.$'
    withdrawal DB 'Withdrawal.$'
    deposit DB 'Deposit.$'
    transfer DB 'Transfer.$'
    billsPayment DB 'Bills Payment.$'
    changePin DB 'Change Pin.$'
    exitMsg DB 'Exit.$'
    invalidMsg DB 'Invalid choice.$'
    
    ; Footer messages
    thankYou DB 13,10,'Thank you for banking with us!',13,10,'$'
    copyright DB 'Copyright 2024',13,10,'$'
    programmer DB 'Programmer: YCANY ASHRA TUAGNON SANCHEZ',13,10,'$'
    
    ; Variable to store user choice
    userChoice DB ?
    
    ; Utility
    newLine DB 13,10,'$'

.CODE
ProgramStart:
    ; Initialize data segment
    mov ax, @data
    mov ds, ax
    
    ; Display ATM header
    mov ah, 09h
    mov dx, OFFSET header1
    int 21h
    
    mov ah, 09h
    mov dx, OFFSET header2
    int 21h
    
    mov ah, 09h
    mov dx, OFFSET header3
    int 21h
    
    ; Display menu options
    mov ah, 09h
    mov dx, OFFSET option1
    int 21h
    
    mov ah, 09h
    mov dx, OFFSET option2
    int 21h
    
    mov ah, 09h
    mov dx, OFFSET option3
    int 21h
    
    mov ah, 09h
    mov dx, OFFSET option4
    int 21h
    
    mov ah, 09h
    mov dx, OFFSET option5
    int 21h
    
    mov ah, 09h
    mov dx, OFFSET option6
    int 21h
    
    mov ah, 09h
    mov dx, OFFSET option7
    int 21h
    
    ; Get user input
    mov ah, 09h
    mov dx, OFFSET inputPrompt
    int 21h
    
    mov ah, 01h                     ; Read character
    int 21h
    mov userChoice, al              ; Store user choice
    
    ; Display choice confirmation
    mov ah, 09h
    mov dx, OFFSET choiceMsg1
    int 21h
    
    mov ah, 02h                     ; Display the chosen number
    mov dl, userChoice
    int 21h
    
    mov ah, 09h
    mov dx, OFFSET choiceMsg2
    int 21h
    
    ; Determine which transaction was chosen
    mov al, userChoice
    cmp al, '1'
    je Choice1
    cmp al, '2'
    je Choice2
    cmp al, '3'
    je Choice3
    cmp al, '4'
    je Choice4
    cmp al, '5'
    je Choice5
    cmp al, '6'
    je Choice6
    cmp al, '7'
    je Choice7
    jmp InvalidChoice               ; If none match, invalid choice
    
Choice1:
    mov ah, 09h
    mov dx, OFFSET balanceInquiry
    int 21h
    jmp DisplayFooter
    
Choice2:
    mov ah, 09h
    mov dx, OFFSET withdrawal
    int 21h
    jmp DisplayFooter
    
Choice3:
    mov ah, 09h
    mov dx, OFFSET deposit
    int 21h
    jmp DisplayFooter
    
Choice4:
    mov ah, 09h
    mov dx, OFFSET transfer
    int 21h
    jmp DisplayFooter
    
Choice5:
    mov ah, 09h
    mov dx, OFFSET billsPayment
    int 21h
    jmp DisplayFooter
    
Choice6:
    mov ah, 09h
    mov dx, OFFSET changePin
    int 21h
    jmp DisplayFooter
    
Choice7:
    mov ah, 09h
    mov dx, OFFSET exitMsg
    int 21h
    jmp DisplayFooter
    
InvalidChoice:
    mov ah, 09h
    mov dx, OFFSET invalidMsg
    int 21h
    jmp DisplayFooter
    
DisplayFooter:
    ; Display footer
    mov ah, 09h
    mov dx, OFFSET thankYou
    int 21h
    
    mov ah, 09h
    mov dx, OFFSET copyright
    int 21h
    
    mov ah, 09h
    mov dx, OFFSET programmer
    int 21h
    
    ; Exit program
    mov ah, 4ch
    int 21h

END ProgramStart