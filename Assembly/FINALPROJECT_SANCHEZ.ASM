; 2000s RETRO CIT-U LIBRARY MANAGEMENT SYSTEM 
; A library system that allows users to register, login, and manage their personal book inventory.
; each person has their distinct accounts and book lists. They are also not allowed to see/modify other users' data.
; Programmer: YCANY ASHRA T. SANCHEZ
; 12/14/25
; FINALPROJECT_SANCHEZ.ASM

.MODEL SMALL
.STACK 100h

.DATA
    ; =============================================================
    ; OPENING SCREEN
    ; =============================================================

    os_SysName  DB 'System: 2000s RETRO CITU PERSONAL LIBRARY MANAGEMENT SYSTEM$'
    os_DevName  DB 'Programmer: YCANY ASHRA T. SANCHEZ$'
    os_Date     DB 'Date:       12/14/25$'
    os_Press    DB 'Press any key to start...$'

    ; =============================================================
    ; CONFIGURATION & COLORS
    ; =============================================================
    MAX_USERS       EQU 5
    BOOKS_PER_USER  EQU 10
    
    ; UI DIMENSIONS
    WIN_LEFT        DB 10
    WIN_RIGHT       DB 70
    WIN_TITLE_TOP   DB 5
    WIN_TITLE_BOT   DB 7
    WIN_BODY_TOP    DB 8
    WIN_BODY_BOT    DB 20
    
    ; COLORS
    COL_BG          DB 00h  ; Black Outer
    COL_TITLE       DB 1Fh  ; Blue Title Bar
    COL_BODY        DB 70h  ; Gray Body (Black Text)
    COL_SUCCESS     DB 2Fh  ; Green Popup
    COL_ERROR       DB 4Fh  ; Red Popup

    ; =============================================================
    ; STRINGS
    ; =============================================================
    sysName     DB 'CITU PERSONAL LIBRARY SYSTEM$'
    progName    DB 'DEV: SANCHEZ YCany ASHRA$'
    
    mOpt1       DB '[1] REGISTER NEW USER$'
    mOpt2       DB '[2] LOGIN SYSTEM     $'
    mOpt3       DB '[3] EXIT             $'
    
    mmOpt1      DB '[1] ADD NEW BOOK       $'
    mmOpt2      DB '[2] VIEW MY INVENTORY  $'
    mmOpt3      DB '[3] UPDATE BOOK DETAILS$'
    mmOpt4      DB '[4] DELETE BOOK        $'
    mmOpt5      DB '[5] LOGOUT             $'

    p_user      DB 'USERNAME: $'
    p_pass      DB 'PASSWORD: $'
    
    p_id        DB 'BOOK ID:  $'
    p_title     DB 'TITLE:    $'
    p_auth      DB 'AUTHOR:   $'
    p_qty       DB 'QUANTITY: $'
    
    txt_ViewTitle DB '[ MY INVENTORY LIST ]$'
    th_id         DB 'ID      TITLE                  AUTHOR             QUANTITY$'
    th_title      DB 'TITLE$'
    th_auth       DB 'AUTHOR$'
    th_qty        DB 'QTY$'
    
    msgSuccess  DB ' SUCCESS! OPERATION COMPLETED.$'
    msgFail     DB ' ERROR! INVALID OR NOT FOUND.$'
    msgFull     DB ' ERROR! NO EMPTY SLOTS.$'
    msgEmpty    DB ' NOTICE: NO BOOKS FOUND.$'
    msgConf     DB ' DELETE RECORD? (Y/N): $'
    msgSlotEmp  DB '      --- [ EMPTY ] ---       $'
    msgPressKey DB ' Press any key...$'
    
    separ       DB ' | $'

    ; =============================================================
    ; BUFFERS
    ; =============================================================

    inID        DB 6, ?, 6 DUP('$')
    inTitle     DB 21, ?, 21 DUP('$')
    inAuth      DB 16, ?, 16 DUP('$')
    inQty       DB 6, ?, 6 DUP('$')
    
    inUser      DB 11, ?, 11 DUP('$')
    inPass      DB 11, ?, 11 DUP('$')
    
    ; Global Variables
    currUserIdx DW 0  
    targetIdx   DW 0  
    tempCalc    DW 0  

    ; =============================================================
    ; DATABASES
    ; =============================================================
    userCount   DW 0
    uUsers      DB 55 DUP('$') 
    uPass       DB 55 DUP('$') 
    
    ids         DB 300 DUP('$')     ; 6 chars
    titles      DB 1050 DUP('$')    ; 21 chars
    authors     DB 800 DUP('$')     ; 16 chars
    qtys        DB 300 DUP('$')     ; 6 chars

.CODE

MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    MOV ES, AX 
    
    ; Initialize Video Mode
    MOV AH, 00h
    MOV AL, 03h
    INT 10h

    ; =============================================================
    ; OPENING SCREEN (NEW CODE ADDED HERE)
    ; =============================================================
    
    ; Draw Box for Opening Screen (Blue Background like your titles)
    MOV AH, 06h
    MOV AL, 00h
    MOV BH, 1Fh     ; Blue Background, White Text
    MOV CH, 08h     ; Top
    MOV CL, 0Ah     ; Left
    MOV DH, 10h     ; Bottom
    MOV DL, 46h     ; Right (70 decimal)
    INT 10h

    ; 1. Print System Name
    MOV AH, 02h     ; Set Cursor
    MOV BH, 00h
    MOV DH, 0Ah     ; Row
    MOV DL, 0Ch     ; Column
    INT 10h
    
    LEA DX, os_SysName
    MOV AH, 09h
    INT 21h

    ; 2. Print Programmer Name
    MOV AH, 02h
    MOV BH, 00h
    MOV DH, 0Ch     ; Row
    MOV DL, 0Ch     ; Column
    INT 10h
    
    LEA DX, os_DevName
    MOV AH, 09h
    INT 21h

    ; 3. Print Date
    MOV AH, 02h
    MOV BH, 00h
    MOV DH, 0Eh     ; Row
    MOV DL, 0Ch     ; Column
    INT 10h
    
    LEA DX, os_Date
    MOV AH, 09h
    INT 21h

    ; 4. Print "Press any key to start..."
    MOV AH, 02h
    MOV BH, 00h
    MOV DH, 10h     ; Row
    MOV DL, 0Ch     ; Column
    INT 10h
    
    LEA DX, os_Press
    MOV AH, 09h
    INT 21h

    ; Pause - Wait for key press
    MOV AH, 07h     ; Input without echo
    INT 21h

    ; =============================================================
    ; END OPENING SCREEN -> CONTINUE TO AUTH SYSTEM
    ; =============================================================

AUTH_HOME:
    CALL DRAW_BASE_UI
    
    MOV DH, 0Ah
    MOV DL, 1Eh 
    CALL SET_CURSOR
    LEA DX, mOpt1
    CALL PRINT_STR
    
    MOV DH, 0Ch
    MOV DL, 1Eh
    CALL SET_CURSOR
    LEA DX, mOpt2
    CALL PRINT_STR
    
    MOV DH, 0Eh
    MOV DL, 1Eh
    CALL SET_CURSOR
    LEA DX, mOpt3
    CALL PRINT_STR
    
    MOV DH, 10h
    MOV DL, 26h 
    CALL SET_CURSOR
    MOV AH, 01h
    INT 21h
    
    CMP AL, '1'
    JE GO_REG
    CMP AL, '2'
    JE GO_LOG
    CMP AL, '3'
    JE GO_EXIT
    JMP AUTH_HOME

GO_REG:
    CALL PROC_REGISTER
    JMP AUTH_HOME
GO_LOG:
    CALL PROC_LOGIN
    JMP AUTH_HOME
GO_EXIT:
    MOV AH, 4Ch
    INT 21h

; =============================================================
; DASHBOARD
; =============================================================
MENU_HOME:
    CALL DRAW_BASE_UI
    
    MOV DH, 09h
    MOV DL, 1Ch
    CALL SET_CURSOR
    LEA DX, mmOpt1
    CALL PRINT_STR
    
    MOV DH, 0Ah
    MOV DL, 1Ch
    CALL SET_CURSOR
    LEA DX, mmOpt2
    CALL PRINT_STR
    
    MOV DH, 0Bh
    MOV DL, 1Ch
    CALL SET_CURSOR
    LEA DX, mmOpt3
    CALL PRINT_STR
    
    MOV DH, 0Ch
    MOV DL, 1Ch
    CALL SET_CURSOR
    LEA DX, mmOpt4
    CALL PRINT_STR
    
    MOV DH, 0Eh
    MOV DL, 1Ch
    CALL SET_CURSOR
    LEA DX, mmOpt5
    CALL PRINT_STR
    
    MOV DH, 10h
    MOV DL, 26h
    CALL SET_CURSOR
    MOV AH, 01h
    INT 21h
    
    CMP AL, '1'
    JE M_ADD
    CMP AL, '2'
    JE M_VIEW
    CMP AL, '3'
    JE M_UPD
    CMP AL, '4'
    JE M_DEL
    CMP AL, '5'
    JE M_LOGOUT
    JMP MENU_HOME

M_ADD:
    CALL PROC_ADD_BOOK
    JMP MENU_HOME
M_VIEW:
    CALL PROC_VIEW_BOOKS
    JMP MENU_HOME
M_UPD:
    CALL PROC_UPDATE_BOOK
    JMP MENU_HOME
M_DEL:
    CALL PROC_DELETE_BOOK
    JMP MENU_HOME
M_LOGOUT:
    JMP AUTH_HOME 

MAIN ENDP

; =============================================================
; PROCEDURES
; =============================================================

PROC_REGISTER PROC
    CALL CLEAR_CONTENT
    
    MOV DH, 09h
    MOV DL, 1Eh 
    CALL SET_CURSOR
    LEA DX, mOpt1 
    CALL PRINT_STR
    
    MOV AX, userCount
    CMP AX, MAX_USERS
    JL REG_START
    JMP REG_FULL
REG_START:

    MOV DH, 0Bh
    MOV DL, 19h 
    CALL SET_CURSOR
    LEA DX, p_user
    CALL PRINT_STR
    MOV DH, 0Bh
    MOV DL, 24h
    CALL SET_CURSOR
    LEA DX, inUser
    CALL GET_INPUT_STRING 
    
    MOV DH, 0Ch
    MOV DL, 19h
    CALL SET_CURSOR
    LEA DX, p_pass
    CALL PRINT_STR
    MOV DH, 0Ch
    MOV DL, 24h
    CALL SET_CURSOR
    LEA DX, inPass
    CALL GET_INPUT_STRING 
    
    MOV AX, userCount
    MOV BX, 11
    MUL BX
    LEA DI, uUsers
    ADD DI, AX
    LEA SI, inUser
    MOV BX, 11
    CALL SAVE_INPUT
    
    MOV AX, userCount
    MOV BX, 11
    MUL BX
    LEA DI, uPass
    ADD DI, AX
    LEA SI, inPass
    MOV BX, 11
    CALL SAVE_INPUT
    
    INC userCount
    CALL POPUP_SUCCESS
    RET

REG_FULL:
    CALL POPUP_FAIL
    RET
PROC_REGISTER ENDP

PROC_LOGIN PROC
    CALL CLEAR_CONTENT
    
    MOV DH, 09h
    MOV DL, 20h 
    CALL SET_CURSOR
    LEA DX, mOpt2 
    CALL PRINT_STR
    
    MOV DH, 0Bh
    MOV DL, 19h 
    CALL SET_CURSOR
    LEA DX, p_user
    CALL PRINT_STR
    MOV DH, 0Bh 
    MOV DL, 24h 
    CALL SET_CURSOR
    LEA DX, inUser
    CALL GET_INPUT_STRING 
    
    MOV DH, 0Ch
    MOV DL, 19h
    CALL SET_CURSOR
    LEA DX, p_pass
    CALL PRINT_STR
    MOV DH, 0Ch 
    MOV DL, 24h
    CALL SET_CURSOR
    LEA DX, inPass
    CALL GET_INPUT_STRING 
    
    MOV CX, userCount
    CMP CX, 0
    JNE LOG_START
    JMP LOG_FAIL
LOG_START:
    
    MOV targetIdx, 0
LOG_CHECK:
    PUSH CX
    MOV AX, targetIdx
    MOV BX, 11
    MUL BX
    LEA DI, uUsers
    ADD DI, AX
    LEA SI, inUser
    CALL STR_COMP
    
    CMP AX, 1
    JE LOG_PASS_CHK
    JMP LOG_NEXT
LOG_PASS_CHK:
    
    MOV AX, targetIdx
    MOV BX, 11
    MUL BX
    LEA DI, uPass
    ADD DI, AX
    LEA SI, inPass
    CALL STR_COMP
    
    CMP AX, 1
    JE LOG_SUCCESS
    JMP LOG_NEXT
    
LOG_SUCCESS:
    POP CX
    MOV AX, targetIdx
    MOV currUserIdx, AX
    JMP MENU_HOME

LOG_NEXT:
    INC targetIdx
    POP CX
    
    DEC CX
    CMP CX, 0
    JNE LOG_CONT
    JMP LOG_FAIL
LOG_CONT:
    JMP LOG_CHECK
    
LOG_FAIL:
    CALL POPUP_FAIL
    RET
PROC_LOGIN ENDP

PROC_ADD_BOOK PROC
    CALL CLEAR_CONTENT
    
    MOV DH, 09h
    MOV DL, 1Fh
    CALL SET_CURSOR
    LEA DX, mmOpt1
    CALL PRINT_STR
    
    MOV CX, BOOKS_PER_USER
    MOV targetIdx, 0
    
ADD_SCAN_LOOP:
    PUSH CX
    
    MOV AX, currUserIdx
    MOV BX, 10
    MUL BX
    ADD AX, targetIdx
    MOV tempCalc, AX
    
    MOV BX, 6
    MUL BX
    LEA DI, ids
    ADD DI, AX
    
    MOV AL, [DI]
    CMP AL, '$'
    JE ADD_FOUND_SLOT
    
    INC targetIdx
    POP CX
    DEC CX
    JNZ ADD_SCAN_LOOP
    JMP ADD_FULL_RET

ADD_FOUND_SLOT:
    POP CX 
    
    MOV DH, 0Bh
    MOV DL, 19h
    CALL SET_CURSOR
    LEA DX, p_id
    CALL PRINT_STR
    MOV DH, 0Bh
    MOV DL, 24h
    CALL SET_CURSOR
    LEA DX, inID
    CALL GET_INPUT_STRING 
    
    MOV DH, 0Ch
    MOV DL, 19h
    CALL SET_CURSOR
    LEA DX, p_title
    CALL PRINT_STR
    MOV DH, 0Ch
    MOV DL, 24h
    CALL SET_CURSOR
    LEA DX, inTitle
    CALL GET_INPUT_STRING 
    
    MOV DH, 0Dh
    MOV DL, 19h
    CALL SET_CURSOR
    LEA DX, p_auth
    CALL PRINT_STR
    MOV DH, 0Dh
    MOV DL, 24h
    CALL SET_CURSOR
    LEA DX, inAuth
    CALL GET_INPUT_STRING 
    
    MOV DH, 0Eh
    MOV DL, 19h
    CALL SET_CURSOR
    LEA DX, p_qty
    CALL PRINT_STR
    MOV DH, 0Eh
    MOV DL, 24h
    CALL SET_CURSOR
    LEA DX, inQty
    CALL GET_INPUT_STRING 
    
    MOV AX, tempCalc
    MOV BX, 6
    MUL BX
    LEA DI, ids
    ADD DI, AX
    LEA SI, inID
    MOV BX, 6
    CALL SAVE_INPUT
    
    MOV AX, tempCalc
    MOV BX, 21
    MUL BX
    LEA DI, titles
    ADD DI, AX
    LEA SI, inTitle
    MOV BX, 21
    CALL SAVE_INPUT
    
    MOV AX, tempCalc
    MOV BX, 16
    MUL BX
    LEA DI, authors
    ADD DI, AX
    LEA SI, inAuth
    MOV BX, 16
    CALL SAVE_INPUT
    
    MOV AX, tempCalc
    MOV BX, 6
    MUL BX
    LEA DI, qtys
    ADD DI, AX
    LEA SI, inQty
    MOV BX, 6
    CALL SAVE_INPUT
    
    CALL POPUP_SUCCESS
    RET

ADD_FULL_RET:
    CALL POPUP_FAIL
    RET
PROC_ADD_BOOK ENDP

PROC_VIEW_BOOKS PROC
    CALL CLEAR_CONTENT
    
    MOV DH, 09h
    MOV DL, 1Dh 
    CALL SET_CURSOR
    LEA DX, txt_ViewTitle
    CALL PRINT_STR
    
    MOV DH, 0Bh
    MOV DL, 0Ch 
    CALL SET_CURSOR
    LEA DX, th_id
    CALL PRINT_STR
    
    MOV DL, 15h 
    CALL SET_CURSOR
    LEA DX, th_title
    CALL PRINT_STR
    
    MOV DL, 2Ch 
    CALL SET_CURSOR
    LEA DX, th_auth
    CALL PRINT_STR
    
    MOV DL, 40h 
    CALL SET_CURSOR
    LEA DX, th_qty
    CALL PRINT_STR
    
    MOV targetIdx, 0 
    MOV DH, 0Dh 
    MOV CX, 10  

V_LOOP:
    PUSH CX
    PUSH DX 
    
    MOV AX, currUserIdx
    MOV BX, 10
    MUL BX
    ADD AX, targetIdx
    MOV tempCalc, AX
    
    MOV AX, tempCalc
    MOV BX, 6
    MUL BX
    LEA SI, ids
    ADD SI, AX
    MOV AL, [SI]
    CMP AL, '$'
    JE V_PRINT_EMPTY
    
    POP DX
    PUSH DX
    MOV DL, 0Ch
    CALL SET_CURSOR
    MOV AX, tempCalc
    MOV BX, 6
    MUL BX
    LEA DX, ids
    ADD DX, AX
    CALL PRINT_STR
    
    POP DX
    PUSH DX
    MOV DL, 15h
    CALL SET_CURSOR
    MOV AX, tempCalc
    MOV BX, 21
    MUL BX
    LEA DX, titles
    ADD DX, AX
    CALL PRINT_STR
    
    POP DX
    PUSH DX
    MOV DL, 2Ch
    CALL SET_CURSOR
    MOV AX, tempCalc
    MOV BX, 16
    MUL BX
    LEA DX, authors
    ADD DX, AX
    CALL PRINT_STR
    
    POP DX
    PUSH DX
    MOV DL, 40h
    CALL SET_CURSOR
    MOV AX, tempCalc
    MOV BX, 6
    MUL BX
    LEA DX, qtys
    ADD DX, AX
    CALL PRINT_STR
    
    JMP V_NEXT

V_PRINT_EMPTY:
    POP DX
    PUSH DX
    MOV DL, 15h
    CALL SET_CURSOR
    LEA DX, msgSlotEmp
    CALL PRINT_STR

V_NEXT:
    INC targetIdx
    POP DX
    INC DH 
    POP CX
    
    DEC CX
    CMP CX, 0
    JNE V_CONT
    JMP V_DONE
V_CONT:
    JMP V_LOOP

V_DONE:
    MOV DH, 16h
    MOV DL, 1Bh
    CALL SET_CURSOR
    LEA DX, msgPressKey
    CALL PRINT_STR
    MOV AH, 07h
    INT 21h
    RET
PROC_VIEW_BOOKS ENDP

PROC_UPDATE_BOOK PROC
    CALL CLEAR_CONTENT
    
    MOV DH, 09h
    MOV DL, 1Bh
    CALL SET_CURSOR
    LEA DX, mmOpt3
    CALL PRINT_STR
    
    MOV DH, 0Bh
    MOV DL, 19h
    CALL SET_CURSOR
    LEA DX, p_id
    CALL PRINT_STR
    MOV DH, 0Bh
    MOV DL, 24h
    CALL SET_CURSOR
    LEA DX, inID
    CALL GET_INPUT_STRING 
    
    MOV CX, BOOKS_PER_USER
    MOV targetIdx, 0
    
UPD_SEARCH:
    PUSH CX
    
    MOV AX, currUserIdx
    MOV BX, 10
    MUL BX
    ADD AX, targetIdx
    MOV tempCalc, AX
    
    MOV AX, tempCalc
    MOV BX, 6
    MUL BX
    LEA DI, ids
    ADD DI, AX
    LEA SI, inID
    CALL STR_COMP
    
    CMP AX, 1
    JE UPD_FOUND_JMP
    JMP UPD_NEXT
UPD_FOUND_JMP:
    JMP UPD_FOUND
    
UPD_NEXT:
    INC targetIdx
    POP CX
    DEC CX
    JNZ UPD_SEARCH
    JMP UPD_FAIL

UPD_FOUND:
    POP CX 
    
    MOV DH, 0Dh
    MOV DL, 19h
    CALL SET_CURSOR
    LEA DX, p_title
    CALL PRINT_STR
    MOV DH, 0Dh
    MOV DL, 24h
    CALL SET_CURSOR
    LEA DX, inTitle
    CALL GET_INPUT_STRING 
    
    MOV DH, 0Eh
    MOV DL, 19h
    CALL SET_CURSOR
    LEA DX, p_auth
    CALL PRINT_STR
    MOV DH, 0Eh
    MOV DL, 24h
    CALL SET_CURSOR
    LEA DX, inAuth
    CALL GET_INPUT_STRING 
    
    MOV DH, 0Fh
    MOV DL, 19h
    CALL SET_CURSOR
    LEA DX, p_qty
    CALL PRINT_STR
    MOV DH, 0Fh
    MOV DL, 24h
    CALL SET_CURSOR
    LEA DX, inQty
    CALL GET_INPUT_STRING 
    
    MOV AX, tempCalc
    
    PUSH AX
    MOV BX, 21
    MUL BX
    LEA DI, titles
    ADD DI, AX
    LEA SI, inTitle
    MOV BX, 21
    CALL SAVE_INPUT
    POP AX
    
    PUSH AX
    MOV BX, 16
    MUL BX
    LEA DI, authors
    ADD DI, AX
    LEA SI, inAuth
    MOV BX, 16
    CALL SAVE_INPUT
    POP AX
    
    MOV BX, 6
    MUL BX
    LEA DI, qtys
    ADD DI, AX
    LEA SI, inQty
    MOV BX, 6
    CALL SAVE_INPUT
    
    CALL POPUP_SUCCESS
    RET

UPD_FAIL:
    CALL POPUP_FAIL
    RET
PROC_UPDATE_BOOK ENDP

PROC_DELETE_BOOK PROC
    CALL CLEAR_CONTENT
    
    MOV DH, 09h
    MOV DL, 1Fh
    CALL SET_CURSOR
    LEA DX, mmOpt4
    CALL PRINT_STR
    
    MOV DH, 0Bh
    MOV DL, 19h
    CALL SET_CURSOR
    LEA DX, p_id
    CALL PRINT_STR
    MOV DH, 0Bh
    MOV DL, 24h
    CALL SET_CURSOR
    LEA DX, inID
    CALL GET_INPUT_STRING 
    
    MOV CX, BOOKS_PER_USER
    MOV targetIdx, 0
    
DEL_SEARCH:
    PUSH CX
    
    MOV AX, currUserIdx
    MOV BX, 10
    MUL BX
    ADD AX, targetIdx
    MOV tempCalc, AX
    
    MOV AX, tempCalc
    MOV BX, 6
    MUL BX
    LEA DI, ids
    ADD DI, AX
    LEA SI, inID
    CALL STR_COMP
    
    CMP AX, 1
    JE DEL_FOUND_JMP
    JMP DEL_NEXT
DEL_FOUND_JMP:
    JMP DEL_FOUND
    
DEL_NEXT:
    INC targetIdx
    POP CX
    DEC CX
    JNZ DEL_SEARCH
    JMP DEL_FAIL

DEL_FOUND:
    POP CX 
    
    MOV DH, 0Dh
    MOV DL, 1Dh
    CALL SET_CURSOR
    LEA DX, msgConf
    CALL PRINT_STR
    
    MOV AH, 01h
    INT 21h
    
    CMP AL, 'Y'
    JE DEL_DO_IT
    CMP AL, 'y'
    JE DEL_DO_IT
    
    JMP DEL_CANCEL

DEL_DO_IT:
    MOV AX, tempCalc
    MOV BX, 6
    MUL BX
    LEA DI, ids
    ADD DI, AX
    MOV AL, '$'
    MOV [DI], AL 
    
    CALL POPUP_SUCCESS
    RET

DEL_CANCEL:
    RET
DEL_FAIL:
    CALL POPUP_FAIL
    RET
PROC_DELETE_BOOK ENDP

; =============================================================
; UTILS & GRAPHICS
; =============================================================

DRAW_BASE_UI PROC
    MOV AH, 06h
    MOV AL, 00h
    MOV BH, COL_BG
    MOV CX, 0000h
    MOV DX, 184Fh
    INT 10h
    
    MOV AH, 06h
    MOV AL, 00h
    MOV BH, COL_TITLE
    MOV CH, WIN_TITLE_TOP
    MOV CL, WIN_LEFT
    MOV DH, WIN_TITLE_BOT
    MOV DL, WIN_RIGHT
    INT 10h
    
    MOV AH, 06h
    MOV AL, 00h
    MOV BH, COL_BODY
    MOV CH, WIN_BODY_TOP
    MOV CL, WIN_LEFT
    MOV DH, WIN_BODY_BOT
    MOV DL, WIN_RIGHT
    INT 10h
    
    MOV DH, 06h
    MOV DL, 1Ah 
    CALL SET_CURSOR
    LEA DX, sysName
    CALL PRINT_STR
    
    RET
DRAW_BASE_UI ENDP

CLEAR_CONTENT PROC
    MOV AH, 06h
    MOV AL, 00h
    MOV BH, COL_BODY
    MOV CH, WIN_BODY_TOP
    MOV CL, WIN_LEFT
    MOV DH, WIN_BODY_BOT
    MOV DL, WIN_RIGHT
    INT 10h
    RET
CLEAR_CONTENT ENDP

GET_INPUT_STRING PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI

    MOV SI, DX      
    MOV CL, [SI]    
    MOV CH, 0
    INC SI          
    MOV DI, SI      
    INC SI          
    MOV BX, 0       

INPUT_LOOP:
    MOV AH, 00h
    INT 16h         

    CMP AL, 0Dh     
    JE INPUT_DONE

    CMP AL, 08h     
    JE INPUT_BACKSPACE

    CMP BX, CX
    JGE INPUT_LOOP  

    MOV [SI], AL
    INC SI
    INC BX

    PUSH CX
    MOV AH, 09h
    MOV BH, 00h
    MOV BL, COL_BODY 
    MOV CX, 1
    INT 10h
    POP CX

    PUSH AX
    PUSH BX
    MOV AH, 03h
    MOV BH, 00h
    INT 10h
    INC DL
    MOV AH, 02h
    INT 10h
    POP BX
    POP AX
    
    JMP INPUT_LOOP

INPUT_BACKSPACE:
    CMP BX, 0
    JE INPUT_LOOP

    DEC SI
    DEC BX

    PUSH AX
    PUSH BX
    MOV AH, 03h
    MOV BH, 00h
    INT 10h
    DEC DL
    MOV AH, 02h
    INT 10h
    
    MOV AH, 09h
    MOV AL, ' '
    MOV BH, 00h
    MOV BL, COL_BODY
    MOV CX, 1
    INT 10h
    POP BX
    POP AX
    
    JMP INPUT_LOOP

INPUT_DONE:
    MOV [DI], BL    
    MOV BYTE PTR [SI], '$' 

    POP DI
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
    RET
GET_INPUT_STRING ENDP

DRAW_WINDOW PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    
    MOV AH, 06h
    MOV AL, 00h
    INT 10h
    
    POP DX
    POP CX
    POP BX
    POP AX
    RET
DRAW_WINDOW ENDP

SET_CURSOR PROC
    PUSH AX
    PUSH BX
    MOV AH, 02h
    MOV BH, 00h 
    INT 10h
    POP BX
    POP AX
    RET
SET_CURSOR ENDP

PRINT_STR PROC
    PUSH AX
    MOV AH, 09h
    INT 21h
    POP AX
    RET
PRINT_STR ENDP

SAVE_INPUT PROC
    PUSH DI
    PUSH SI
    PUSH CX
    
    MOV CX, BX
    MOV AL, '$'
SI_CLEAR:
    MOV [DI], AL
    INC DI
    LOOP SI_CLEAR
    
    POP CX
    POP SI
    POP DI
    
    INC SI
    MOV CL, [SI]
    MOV CH, 0
    INC SI

    CMP CX, 0
    JE SI_DONE

    CMP CX, BX
    JL SI_LOOP
    MOV CX, BX
    DEC CX
    SI_LOOP:
MOV AL, [SI]
MOV [DI], AL
INC SI
INC DI
LOOP SI_LOOP
SI_DONE:
MOV AL, '$'
MOV [DI], AL
RET
SAVE_INPUT ENDP
STR_COMP PROC
PUSH SI
PUSH DI
INC SI
INC SI
SC_LOOP:
MOV AL, [SI]
MOV BL, [DI]
CMP AL, 0Dh
JE SC_MATCH_CHK
CMP AL, '$'
JE SC_MATCH_CHK
CMP AL, BL
JNE SC_NOMATCH
INC SI
INC DI
JMP SC_LOOP
SC_MATCH_CHK:
CMP BL, '$'
JE SC_MATCH
JMP SC_NOMATCH
SC_MATCH:
MOV AX, 1
POP DI
POP SI
RET
SC_NOMATCH:
MOV AX, 0
POP DI
POP SI
RET
STR_COMP ENDP
POPUP_SUCCESS PROC
MOV CH, 0Eh
MOV CL, 19h
MOV DH, 10h
MOV DL, 39h
MOV BH, COL_SUCCESS
CALL DRAW_WINDOW
MOV DH, 0Fh
MOV DL, 1Bh
CALL SET_CURSOR
LEA DX, msgSuccess
CALL PRINT_STR

MOV AH, 07h     
INT 21h
RET
POPUP_SUCCESS ENDP
POPUP_FAIL PROC
MOV CH, 0Eh
MOV CL, 19h
MOV DH, 10h
MOV DL, 39h
MOV BH, COL_ERROR
CALL DRAW_WINDOW
MOV DH, 0Fh
MOV DL, 1Ch
CALL SET_CURSOR
LEA DX, msgFail
CALL PRINT_STR

MOV AH, 07h     
INT 21h
RET
POPUP_FAIL ENDP
END MAIN