; Filename: EXAM2.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: September 26, 2025
; Fishbook assembply part 2 with changing bg color
; Enhanced with ASCII box-drawing characters (191-197)

.model small
.stack 100h

.data
    ; Labels
    txt_title       db "FISHBOOK ACCOUNT REGISTRATION",'$'
    txt_name        db "Enter Full Name: ",'$'
    txt_bday        db "Enter Birthday: ",'$'
    txt_gender      db "Enter Gender: ",'$'
    txt_email       db "Enter Email Address:",'$'
    txt_pass        db "Enter Password:",'$'
    txt_review      db "Please review account registration details below:",'$'
    txt_lbl_name    db "Full Name: ",'$'
    txt_lbl_bday    db "Birthday: ",'$'
    txt_lbl_gender  db "Gender: ",'$'
    txt_lbl_email   db "Email Address: ",'$'
    txt_lbl_pass    db "Password: ",'$'
    txt_submit      db " SUBMIT ",'$'
    txt_cancel      db " CANCEL ",'$'
    txt_edit        db " EDIT ",'$'

    ; Pre-built border strings using ASCII box characters
    border_top      db 218,21 dup(196),194,31 dup(196),191,'$'     ; ┌───┬───┐
    border_mid      db 195,21 dup(196),197,31 dup(196),180,'$'     ; ├───┼───┤
    border_bot      db 192,21 dup(196),193,31 dup(196),217,'$'     ; └───┴───┘
    border_left     db 179,'$'                                      ; │
    border_right    db 179,'$'                                      ; │
    
    ; Input buffers (maxLen, actualLen, buffer...)
    inputName       db 30, ?, 30 dup(0)
    inputBday       db 20, ?, 20 dup(0)
    inputGender     db 10, ?, 10 dup(0)
    inputEmail      db 30, ?, 30 dup(0)
    inputPass       db 20, ?, 20 dup(0)

    ; Choice prompt
    txt_how         db "How do you like to display the summary table?",'$'
    txt_choice1     db "1 - blue background",'$'
    txt_choice2     db "2 - red background",'$'
    txt_enterchoice db "Enter your choice:",'$'
    txt_error       db "INVALID INPUT!",'$'
    txt_exit        db "Program Exitted",'$'

    choice          db ?
    tableColor      db ?

.code

;——— Macros ————————————————————————————————————————————————————————
setcursor MACRO row,col
    mov ah,02h
    mov bh,0
    mov dh,row
    mov dl,col
    int 10h
ENDM

rendercVar MACRO ch,page,colorVar,count
    mov ah,09h       ; BIOS: write character in AL, attribute in BL
    mov al,ch
    mov bh,page
    mov bl,colorVar
    mov cx,count
    int 10h
ENDM

renderc MACRO ch,page,color,count
    mov ah,09h
    mov al,ch
    mov bh,page
    mov bl,color
    mov cx,count
    int 10h
ENDM

colorz MACRO color,count
    mov ah,09h
    mov bl,color
    mov cx,count
    int 10h
ENDM

;——— Program entry ——————————————————————————————————————————————————
start:
    mov ax,@data
    mov ds,ax

    ; Switch to 80×25 text mode (also clears screen)
    mov ah,00h
    mov al,03h
    int 10h

    ; Print title & field prompts (rows 0–5)
    setcursor 0,0
    mov ah,09h
    mov dx,offset txt_title
    int 21h

    setcursor 1,0
    mov ah,09h
    mov dx,offset txt_name
    int 21h

    setcursor 2,0
    mov ah,09h
    mov dx,offset txt_bday
    int 21h

    setcursor 3,0
    mov ah,09h
    mov dx,offset txt_gender
    int 21h

    setcursor 4,0
    mov ah,09h
    mov dx,offset txt_email
    int 21h

    setcursor 5,0
    mov ah,09h
    mov dx,offset txt_pass
    int 21h

    ; Read each field with buffered DOS input (AH=0Ah)
    setcursor 1,17
    mov ah,0Ah
    mov dx,offset inputName
    int 21h

    setcursor 2,16
    mov ah,0Ah
    mov dx,offset inputBday
    int 21h

    setcursor 3,14
    mov ah,0Ah
    mov dx,offset inputGender
    int 21h

    setcursor 4,21
    mov ah,0Ah
    mov dx,offset inputEmail
    int 21h

    setcursor 5,16
    mov ah,0Ah
    mov dx,offset inputPass
    int 21h

    ; Append '$' after each input
    lea si,inputName+2
    mov cl,inputName[1]
    mov ch,0
    add si,cx
    mov byte ptr [si],'$'

    lea si,inputBday+2
    mov cl,inputBday[1]
    mov ch,0
    add si,cx
    mov byte ptr [si],'$'

    lea si,inputGender+2
    mov cl,inputGender[1]
    mov ch,0
    add si,cx
    mov byte ptr [si],'$'

    lea si,inputEmail+2
    mov cl,inputEmail[1]
    mov ch,0
    add si,cx
    mov byte ptr [si],'$'

    lea si,inputPass+2
    mov cl,inputPass[1]
    mov ch,0
    add si,cx
    mov byte ptr [si],'$'

    ; Go to color‐choice menu
    jmp colorMenu

;——— Color choice menu & dispatch ————————————————————————————————————
colorMenu:
    ; Print choice text at rows 6–8
    setcursor 6,0
    mov ah,09h
    mov dx,offset txt_how
    int 21h

    setcursor 7,0
    mov ah,09h
    mov dx,offset txt_choice1
    int 21h

    setcursor 8,0
    mov ah,09h
    mov dx,offset txt_choice2
    int 21h

    setcursor 9,0
    mov ah,09h
    mov dx,offset txt_enterchoice
    int 21h

getChoice:
    mov ah,01h
    int 21h
    mov choice,al

    cmp al,'1'
    je set_blue
    cmp al,'2'
    je set_red

    ;——— invalid key: clear only the old table area (rows 10–24) ———
    mov ah,06h       ; BIOS scroll/window function
    mov al,0         ; AL=0 → clear window instead of scroll
    mov bh,07h       ; blank attr (dark bg, light fg)
    mov ch,10        ; top row = 10
    mov cl,0         ; left col = 0
    mov dh,24        ; bottom row = 24
    mov dl,79        ; right col = 79
    int 10h

    ; Print error at the top of the cleared region
    setcursor 10,0
    mov ah,09h
    mov dx,offset txt_error
    int 21h

    jmp colorMenu

set_blue:
    mov tableColor,1Fh
    jmp renderTable

set_red:
    mov tableColor,4Fh
    jmp renderTable

;——— Table rendering with ASCII box drawing ——————————————————————————
renderTable:
    ; Review header row 11
    setcursor 11,0
    mov ah,09h
    mov dx,offset txt_review
    int 21h

    ; Top border row 12
    setcursor 12,0
    rendercVar 20h,0,tableColor,55    ; background fill
    setcursor 12,0
    mov ah,09h
    mov dx,offset border_top
    int 21h

    ; Row 1 – Full Name
    setcursor 13,0
    rendercVar 20h,0,tableColor,55    ; background fill
    setcursor 13,0
    mov ah,09h
    mov dx,offset border_left
    int 21h
    setcursor 13,1
    mov ah,09h
    mov dx,offset txt_lbl_name
    int 21h
    setcursor 13,22
    mov ah,09h
    mov dx,offset border_left
    int 21h
    setcursor 13,23
    mov ah,09h
    lea dx,inputName+2
    int 21h
    setcursor 13,54
    rendercVar 179,0,tableColor,1     ; │ right border with color
    
    ; Middle border row 14
    setcursor 14,0
    rendercVar 20h,0,tableColor,55    ; background fill
    setcursor 14,0
    mov ah,09h
    mov dx,offset border_mid
    int 21h

    ; Row 2 – Birthday
    setcursor 15,0
    rendercVar 20h,0,tableColor,55    ; background fill
    setcursor 15,0
    mov ah,09h
    mov dx,offset border_left
    int 21h
    setcursor 15,1
    mov ah,09h
    mov dx,offset txt_lbl_bday
    int 21h
    setcursor 15,22
    mov ah,09h
    mov dx,offset border_left
    int 21h
    setcursor 15,23
    mov ah,09h
    lea dx,inputBday+2
    int 21h
    setcursor 15,54
    rendercVar 179,0,tableColor,1     ; │ right border with color

    ; Middle border row 16
    setcursor 16,0
    rendercVar 20h,0,tableColor,55    ; background fill
    setcursor 16,0
    mov ah,09h
    mov dx,offset border_mid
    int 21h

    ; Row 3 – Gender
    setcursor 17,0
    rendercVar 20h,0,tableColor,55    ; background fill
    setcursor 17,0
    mov ah,09h
    mov dx,offset border_left
    int 21h
    setcursor 17,1
    mov ah,09h
    mov dx,offset txt_lbl_gender
    int 21h
    setcursor 17,22
    mov ah,09h
    mov dx,offset border_left
    int 21h
    setcursor 17,23
    mov ah,09h
    lea dx,inputGender+2
    int 21h
    setcursor 17,54
    rendercVar 179,0,tableColor,1     ; │ right border with color

    ; Middle border row 18
    setcursor 18,0
    rendercVar 20h,0,tableColor,55    ; background fill
    setcursor 18,0
    mov ah,09h
    mov dx,offset border_mid
    int 21h

    ; Row 4 – Email
    setcursor 19,0
    rendercVar 20h,0,tableColor,55    ; background fill
    setcursor 19,0
    mov ah,09h
    mov dx,offset border_left
    int 21h
    setcursor 19,1
    mov ah,09h
    mov dx,offset txt_lbl_email
    int 21h
    setcursor 19,22
    mov ah,09h
    mov dx,offset border_left
    int 21h
    setcursor 19,23
    mov ah,09h
    lea dx,inputEmail+2
    int 21h
    setcursor 19,54
    rendercVar 179,0,tableColor,1     ; │ right border with color

    ; Middle border row 20
    setcursor 20,0
    rendercVar 20h,0,tableColor,55    ; background fill
    setcursor 20,0
    mov ah,09h
    mov dx,offset border_mid
    int 21h

    ; Row 5 – Password
    setcursor 21,0
    rendercVar 20h,0,tableColor,55    ; background fill
    setcursor 21,0
    mov ah,09h
    mov dx,offset border_left
    int 21h
    setcursor 21,1
    mov ah,09h
    mov dx,offset txt_lbl_pass
    int 21h
    setcursor 21,22
    mov ah,09h
    mov dx,offset border_left
    int 21h
    setcursor 21,23
    mov ah,09h
    lea dx,inputPass+2
    int 21h
    setcursor 21,54
    rendercVar 179,0,tableColor,1     ; │ right border with color

    ; Bottom border row 22
    setcursor 22,0
    rendercVar 20h,0,tableColor,55    ; background fill
    setcursor 22,0
    mov ah,09h
    mov dx,offset border_bot
    int 21h

    ; Spacer row 23
    setcursor 23,0
    renderc 20h,0,0Fh,55

    ; Buttons row 24
    setcursor 24,1
    renderc 20h,0,4Fh,8
    colorz 4Fh,8
    mov ah,09h
    mov dx,offset txt_submit
    int 21h

    setcursor 24,12
    renderc 20h,0,4Fh,9
    colorz 4Fh,9
    mov ah,09h
    mov dx,offset txt_cancel
    int 21h

    setcursor 24,24
    renderc 20h,0,4Fh,6
    colorz 4Fh,6
    mov ah,09h
    mov dx,offset txt_edit
    int 21h

    ; Back to choice menu
    jmp colorMenu

end start