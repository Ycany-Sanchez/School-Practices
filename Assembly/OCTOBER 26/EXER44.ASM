; ======================================================================
; PROJECT: CITU LIBRARY MANAGEMENT SYSTEM (ROBUST VERSION)
; PLATFORM: DOSBox (TASM/MASM)
; AUTHOR: SANCHEZ, YCANY ASHRA
; DATE: 11/14/2025
; ======================================================================

.MODEL SMALL
.STACK 100h

.DATA
    ; --- CONFIGURATION ---
    MAX_USERS       EQU 5
    MAX_BOOKS       EQU 20
    STR_LEN         EQU 16  ; Fixed stride for storage
    
    ; --- COLORS ---
    C_BOX           DB 70h  ; Gray Box
    C_INPUT         DB 70h  ; Gray Input (No Blink)
    C_RED           DB 4Fh  ; Red Alert
    C_GREEN         DB 2Fh  ; Green Success

    ; --- STRINGS ---
    strTitle        DB ' CITU LIBRARY SYSTEM $'
    strFooter       DB ' Programmer: Sanchez, Ycany Ashra | BSCS-2 $'
    
    ; Menus
    txtLoginMenu    DB ' [1] REGISTER   [2] LOGIN    [3] EXIT $'
    txtMainMenu     DB ' [1]ADD [2]VIEW [3]DEL [4]FIND [5]LOGOUT $'
    
    ; Labels
    lblUser         DB 'Username: $'
    lblPass         DB 'Password: $'
    lblID           DB 'Book ID:  $'
    lblTitle        DB 'Title:    $'
    lblQty          DB 'Quantity: $'
    
    ; Messages
    msgWelcome      DB '     WELCOME TO THE LIBRARY     $'
    msgRegOK        DB ' REGISTRATION SUCCESSFUL! $'
    msgRegFail      DB ' ERROR: DATABASE FULL!    $'
    msgUserExist    DB ' ERROR: USER ALREADY EXISTS! $'
    msgLogFail      DB ' INVALID CREDENTIALS!     $'
    msgBookAdd      DB ' BOOK ADDED SUCCESSFULLY! $'
    msgFull         DB ' INVENTORY FULL!          $'
    msgExists       DB ' ID ALREADY EXISTS!       $'
    msgNotFound     DB ' RECORD NOT FOUND!        $'
    msgDeleted      DB ' RECORD DELETED!          $'
    
    ; Table
    tblHeader       DB 'ID   TITLE                QTY $'
    
    ; --- VARIABLES ---
    cntUsers        DW 0
    cntBooks        DW 0
    
    ; --- STORAGE ARRAYS ---
    ; User Arrays (16 bytes per entry)
    arrU_Name       DB MAX_USERS * STR_LEN DUP(0)
    arrU_Pass       DB MAX_USERS * STR_LEN DUP(0)
    
    ; Book Arrays
    arrB_IDs        DW MAX_BOOKS DUP(0)
    arrB_Titles     DB MAX_BOOKS * 21 DUP(0)
    arrB_Authors    DB MAX_BOOKS * 21 DUP(0)
    arrB_Qtys       DW MAX_BOOKS DUP(0)
    
    ; --- INPUT BUFFER ---
    ; 15 = Max chars (14 real + CR), 0 = Read len, Buffer space
    inputBuf        DB 15, 0, 16 DUP(0) 
    tempID          DW 0
    tempQty         DW 0

.CODE

; ======================================================================
; MAIN ENTRY
; ======================================================================
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    MOV ES, AX

    ; Video Mode 3
    MOV AX, 0003h
    INT 10h
    
    ; Hide Cursor
    MOV AH, 01h
    MOV CX, 2000h
    INT 10h

APP_LOOP:
    CALL DRAW_BG
    CALL AUTH_SCREEN
    JMP APP_LOOP

    MOV AH, 4Ch
    INT 21h
MAIN ENDP

; ======================================================================
; AUTHENTICATION
; ======================================================================
AUTH_SCREEN PROC
AUTH_AGAIN:
    MOV CH, 8
    MOV CL, 20
    MOV DH, 16
    MOV DL, 60
    MOV BH, C_BOX
    CALL DRAW_BOX
    
    MOV DH, 9
    MOV DL, 24
    LEA SI, msgWelcome
    CALL PRINT_AT
    
    MOV DH, 13
    MOV DL, 22
    LEA SI, txtLoginMenu
    CALL PRINT_AT
    
    MOV AH, 00h
    INT 16h
    
    CMP AL, '1'
    JE GO_REG
    CMP AL, '2'
    JE GO_LOG
    CMP AL, '3'
    JE GO_EXIT
    JMP AUTH_AGAIN

GO_REG:
    CALL REGISTER_USER
    CALL DRAW_BG
    JMP AUTH_AGAIN

GO_LOG:
    CALL LOGIN_USER
    CMP AX, 1       ; Check Success Flag
    JE GO_MAIN
    CALL DRAW_BG
    JMP AUTH_AGAIN

GO_EXIT:
    MOV AH, 4Ch
    INT 21h

GO_MAIN:
    CALL MAIN_MENU
    RET
AUTH_SCREEN ENDP

REGISTER_USER PROC
    CALL DRAW_BG
    MOV CH, 6
    MOV CL, 18
    MOV DH, 18
    MOV DL, 62
    MOV BH, C_BOX
    CALL DRAW_BOX
    
    MOV AX, cntUsers
    CMP AX, MAX_USERS
    JAE REG_FULL_ERR
    
    ; 1. Input Username
    MOV DH, 8
    MOV DL, 20
    LEA SI, lblUser
    CALL PRINT_AT
    MOV DL, 32
    CALL INPUT_STRING
    
    ; 2. Check Duplicate
    CALL CHECK_IF_USER_EXISTS
    CMP AX, 1
    JE REG_DUP_ERR
    
    ; 3. Save Username
    LEA DI, arrU_Name
    CALL GET_USER_PTR
    CALL SAVE_BUFFER_TO_MEM
    
    ; 4. Input Password
    MOV DH, 10
    MOV DL, 20
    LEA SI, lblPass
    CALL PRINT_AT
    MOV DL, 32
    CALL INPUT_STRING
    
    ; 5. Save Password
    LEA DI, arrU_Pass
    CALL GET_USER_PTR
    CALL SAVE_BUFFER_TO_MEM
    
    INC cntUsers
    
    MOV DH, 15
    MOV DL, 28
    LEA SI, msgRegOK
    CALL PRINT_GREEN
    CALL PAUSE
    RET

REG_FULL_ERR:
    MOV DH, 12
    MOV DL, 30
    LEA SI, msgRegFail
    CALL PRINT_RED
    CALL PAUSE
    RET

REG_DUP_ERR:
    MOV DH, 12
    MOV DL, 28
    LEA SI, msgUserExist
    CALL PRINT_RED
    CALL PAUSE
    RET
REGISTER_USER ENDP

LOGIN_USER PROC
    CALL DRAW_BG
    MOV CH, 8
    MOV CL, 20
    MOV DH, 14
    MOV DL, 60
    MOV BH, C_BOX
    CALL DRAW_BOX
    
    ; Input Username
    MOV DH, 10
    MOV DL, 22
    LEA SI, lblUser
    CALL PRINT_AT
    MOV DL, 34
    CALL INPUT_STRING
    
    ; Loop through users
    MOV CX, cntUsers
    MOV BX, 0       ; User Index
    
LOGIN_LOOP:
    CMP CX, 0
    JE LOGIN_FAIL
    
    PUSH CX
    PUSH BX
    
    ; Compare Name
    MOV AX, BX
    MOV DX, STR_LEN
    MUL DX
    LEA SI, arrU_Name
    ADD SI, AX
    LEA DI, inputBuf+2
    CALL STR_COMPARE
    
    ; Result in AX (1=Match, 0=No)
    CMP AX, 1
    
    POP BX
    POP CX
    
    JE FOUND_USER
    
    INC BX
    DEC CX
    JMP LOGIN_LOOP

FOUND_USER:
    ; Username matches at Index BX. Check Password.
    MOV DH, 11
    MOV DL, 22
    LEA SI, lblPass
    CALL PRINT_AT
    MOV DL, 34
    CALL INPUT_STRING
    
    PUSH BX
    MOV AX, BX
    MOV DX, STR_LEN
    MUL DX
    LEA SI, arrU_Pass
    ADD SI, AX
    LEA DI, inputBuf+2
    CALL STR_COMPARE
    POP BX
    
    CMP AX, 1
    JE LOGIN_SUCCESS
    JMP LOGIN_FAIL

LOGIN_SUCCESS:
    MOV AX, 1
    RET

LOGIN_FAIL:
    MOV DH, 13
    MOV DL, 30
    LEA SI, msgLogFail
    CALL PRINT_RED
    CALL PAUSE
    MOV AX, 0
    RET
LOGIN_USER ENDP

; ======================================================================
; MAIN MENU
; ======================================================================
MAIN_MENU PROC
MENU_LOOP:
    CALL DRAW_BG
    
    MOV CH, 4
    MOV CL, 10
    MOV DH, 6
    MOV DL, 70
    MOV BH, C_INPUT
    CALL DRAW_BOX
    
    MOV DH, 5
    MOV DL, 15
    LEA SI, txtMainMenu
    MOV BL, C_INPUT
    CALL PRINT_COLOR
    
    MOV AH, 00h
    INT 16h
    
    CMP AL, '1'
    JE APP_ADD
    CMP AL, '2'
    JE APP_VIEW
    CMP AL, '3'
    JE APP_DEL
    CMP AL, '4'
    JE APP_FIND
    CMP AL, '5'
    JE APP_LOGOUT
    JMP MENU_LOOP

APP_ADD:
    CALL ADD_BOOK
    JMP MENU_LOOP
APP_VIEW:
    CALL VIEW_BOOKS
    JMP MENU_LOOP
APP_DEL:
    CALL DEL_BOOK
    JMP MENU_LOOP
APP_FIND:
    CALL FIND_BOOK
    JMP MENU_LOOP
APP_LOGOUT:
    RET
MAIN_MENU ENDP

ADD_BOOK PROC
    CALL DRAW_BG
    MOV CH, 6
    MOV CL, 15
    MOV DH, 18
    MOV DL, 65
    MOV BH, C_BOX
    CALL DRAW_BOX
    
    MOV AX, cntBooks
    CMP AX, MAX_BOOKS
    JAE AB_FULL
    
    MOV DH, 8
    MOV DL, 20
    LEA SI, lblID
    CALL PRINT_AT
    MOV DL, 32
    CALL INPUT_NUM
    MOV tempID, AX
    
    CALL SEARCH_ID
    JNC AB_EXIST
    
    MOV DH, 10
    MOV DL, 20
    LEA SI, lblTitle
    CALL PRINT_AT
    MOV DL, 32
    CALL INPUT_STRING
    LEA DI, arrB_Titles
    CALL GET_BOOK_PTR
    CALL SAVE_BUFFER_TO_MEM
    
    MOV DH, 12
    MOV DL, 20
    LEA SI, lblQty
    CALL PRINT_AT
    MOV DL, 32
    CALL INPUT_NUM
    MOV tempQty, AX
    
    MOV BX, cntBooks
    SHL BX, 1
    MOV AX, tempID
    MOV arrB_IDs[BX], AX
    MOV AX, tempQty
    MOV arrB_Qtys[BX], AX
    
    INC cntBooks
    MOV DH, 15
    MOV DL, 30
    LEA SI, msgBookAdd
    CALL PRINT_GREEN
    CALL PAUSE
    RET

AB_FULL:
    MOV DH, 12
    MOV DL, 30
    LEA SI, msgFull
    CALL PRINT_RED
    CALL PAUSE
    RET
AB_EXIST:
    MOV DH, 12
    MOV DL, 30
    LEA SI, msgExists
    CALL PRINT_RED
    CALL PAUSE
    RET
ADD_BOOK ENDP

VIEW_BOOKS PROC
    CALL DRAW_BG
    MOV DH, 4
    MOV DL, 5
    LEA SI, tblHeader
    CALL PRINT_AT
    
    MOV CX, cntBooks
    CMP CX, 0
    JE VB_EMPTY
    
    MOV BX, 0
    MOV DH, 6
VB_LOOP:
    CMP DH, 22
    JAE VB_PAUSE
    
    PUSH CX
    PUSH BX
    PUSH DX
    
    MOV DL, 5
    CALL SET_CUR
    MOV SI, BX
    SHL SI, 1
    MOV AX, arrB_IDs[SI]
    CALL PRINT_NUM
    
    MOV DL, 10
    CALL SET_CUR
    MOV AX, BX
    PUSH DX
    MOV DX, 21
    MUL DX
    POP DX
    LEA SI, arrB_Titles
    ADD SI, AX
    CALL PRINT_STR_MEM
    
    MOV DL, 32
    CALL SET_CUR
    MOV SI, BX
    SHL SI, 1
    MOV AX, arrB_Qtys[SI]
    CALL PRINT_NUM
    
    POP DX
    POP BX
    POP CX
    
    INC DH
    INC BX
    DEC CX
    JNZ VB_LOOP
    JMP VB_PAUSE
    
VB_EMPTY:
    MOV DH, 10
    MOV DL, 30
    LEA SI, msgNotFound
    CALL PRINT_RED
VB_PAUSE:
    CALL PAUSE
    RET
VIEW_BOOKS ENDP

FIND_BOOK PROC
    CALL DRAW_BG
    MOV CH, 8
    MOV CL, 20
    MOV DH, 14
    MOV DL, 60
    MOV BH, C_BOX
    CALL DRAW_BOX
    
    MOV DH, 10
    MOV DL, 22
    LEA SI, lblID
    CALL PRINT_AT
    MOV DL, 32
    CALL INPUT_NUM
    MOV tempID, AX
    
    CALL SEARCH_ID
    JC FB_NOT
    
    MOV DH, 12
    MOV DL, 30
    LEA SI, msgRegOK ; Reuse Success Msg
    CALL PRINT_GREEN
    CALL PAUSE
    RET
FB_NOT:
    MOV DH, 12
    MOV DL, 30
    LEA SI, msgNotFound
    CALL PRINT_RED
    CALL PAUSE
    RET
FIND_BOOK ENDP

DEL_BOOK PROC
    CALL DRAW_BG
    MOV CH, 8
    MOV CL, 20
    MOV DH, 14
    MOV DL, 60
    MOV BH, C_BOX
    CALL DRAW_BOX
    
    MOV DH, 10
    MOV DL, 22
    LEA SI, lblID
    CALL PRINT_AT
    MOV DL, 32
    CALL INPUT_NUM
    MOV tempID, AX
    
    CALL SEARCH_ID
    JC DB_NOT
    
    MOV AX, cntBooks
    DEC AX
    MOV SI, AX
    
    SHL SI, 1
    SHL BX, 1
    MOV AX, arrB_IDs[SI]
    MOV arrB_IDs[BX], AX
    MOV AX, arrB_Qtys[SI]
    MOV arrB_Qtys[BX], AX
    
    DEC cntBooks
    MOV DH, 12
    MOV DL, 30
    LEA SI, msgDeleted
    CALL PRINT_GREEN
    CALL PAUSE
    RET
DB_NOT:
    MOV DH, 12
    MOV DL, 30
    LEA SI, msgNotFound
    CALL PRINT_RED
    CALL PAUSE
    RET
DEL_BOOK ENDP

; ======================================================================
; UTILITIES & CORE LOGIC
; ======================================================================

; --- INPUT_STRING ---
; Reads string into inputBuf.
; Ensures strict null termination to overwrite any previous garbage/CR.
INPUT_STRING PROC
    PUSH DX
    MOV AX, 0920h
    MOV BX, 0070h ; Gray BG
    MOV CX, 14    ; Limit visual box
    INT 10h
    POP DX
    
    MOV AH, 0Ah
    LEA DX, inputBuf
    INT 21h
    
    ; STRICT NULL TERMINATION
    MOV BL, inputBuf+1  ; Actual Length read
    MOV BH, 0
    MOV inputBuf[BX+2], 0  ; Put 0 at end
    RET
INPUT_STRING ENDP

INPUT_NUM PROC
    CALL INPUT_STRING
    LEA SI, inputBuf+2
    MOV AX, 0
    MOV CX, 10
IN_LOOP:
    MOV BL, [SI]
    CMP BL, 0Dh
    JE IN_DONE
    CMP BL, 0
    JE IN_DONE
    SUB BL, '0'
    MUL CX
    MOV BH, 0
    ADD AX, BX
    INC SI
    JMP IN_LOOP
IN_DONE:
    RET
INPUT_NUM ENDP

; --- SAVE_BUFFER_TO_MEM ---
; Copies from inputBuf+2 to [DI] until 0 or 0Dh
; Terminate with '$'
SAVE_BUFFER_TO_MEM PROC
    LEA SI, inputBuf+2
CPY_LOOP:
    MOV AL, [SI]
    CMP AL, 0
    JE CPY_DONE
    CMP AL, 0Dh
    JE CPY_DONE
    MOV [DI], AL
    INC SI
    INC DI
    JMP CPY_LOOP
CPY_DONE:
    MOV BYTE PTR [DI], '$'
    RET
SAVE_BUFFER_TO_MEM ENDP

; --- STR_COMPARE ---
; Compares Memory [SI] (Ends with $) vs Buffer [DI] (Ends with 0 or 0Dh)
; Returns AX=1 if Match, AX=0 if Diff
STR_COMPARE PROC
SC_LOOP:
    MOV AL, [SI] ; Stored
    MOV BL, [DI] ; Input
    
    CMP AL, '$'
    JE SC_CHK_TERM
    
    CMP AL, BL
    JNE SC_DIFF
    
    INC SI
    INC DI
    JMP SC_LOOP

SC_CHK_TERM:
    ; Stored ended. Input must be 0 or 0Dh
    CMP BL, 0
    JE SC_MATCH
    CMP BL, 0Dh
    JE SC_MATCH
    JMP SC_DIFF

SC_DIFF:
    MOV AX, 0
    RET
SC_MATCH:
    MOV AX, 1
    RET
STR_COMPARE ENDP

CHECK_IF_USER_EXISTS PROC
    MOV CX, cntUsers
    CMP CX, 0
    JE CUE_NO
    MOV BX, 0
CUE_LOOP:
    PUSH CX
    PUSH BX
    
    MOV AX, BX
    MOV DX, STR_LEN
    MUL DX
    LEA SI, arrU_Name
    ADD SI, AX
    LEA DI, inputBuf+2
    CALL STR_COMPARE
    
    POP BX
    POP CX
    
    CMP AX, 1
    JE CUE_YES
    
    INC BX
    DEC CX
    JNZ CUE_LOOP
CUE_NO:
    MOV AX, 0
    RET
CUE_YES:
    MOV AX, 1
    RET
CHECK_IF_USER_EXISTS ENDP

SEARCH_ID PROC
    MOV CX, cntBooks
    MOV BX, 0
    LEA SI, arrB_IDs
SID_LOOP:
    CMP CX, 0
    JE SID_NO
    MOV AX, [SI]
    CMP AX, tempID
    JE SID_YES
    ADD SI, 2
    INC BX
    DEC CX
    JMP SID_LOOP
SID_NO:
    STC
    RET
SID_YES:
    CLC
    RET
SEARCH_ID ENDP

; --- HELPERS ---
DRAW_BG PROC
    MOV AX, 0600h
    MOV BH, 1Fh
    MOV CX, 0000h
    MOV DX, 184Fh
    INT 10h
    MOV AX, 0600h
    MOV BH, 30h
    MOV CX, 0000h
    MOV DX, 024Fh
    INT 10h
    MOV DH, 1
    MOV DL, 25
    LEA SI, strTitle
    MOV BL, 30h
    CALL PRINT_COLOR
    MOV AX, 0600h
    MOV BH, 30h
    MOV CX, 1800h
    MOV DX, 184Fh
    INT 10h
    MOV DH, 24
    MOV DL, 20
    LEA SI, strFooter
    MOV BL, 30h
    CALL PRINT_COLOR
    RET
DRAW_BG ENDP

DRAW_BOX PROC
    MOV AX, 0600h
    INT 10h
    RET
DRAW_BOX ENDP

PRINT_AT PROC
    CALL SET_CUR
    MOV AH, 09h
    LEA DX, [SI]
    INT 21h
    RET
PRINT_AT ENDP

PRINT_RED PROC
    MOV BL, C_RED
    CALL PRINT_COLOR
    RET
PRINT_RED ENDP

PRINT_GREEN PROC
    MOV BL, C_GREEN
    CALL PRINT_COLOR
    RET
PRINT_GREEN ENDP

PRINT_COLOR PROC
    CALL SET_CUR
PC_LOOP:
    MOV AL, [SI]
    CMP AL, '$'
    JE PC_EXIT
    MOV AH, 09h
    MOV BH, 0
    MOV CX, 1
    INT 10h
    INC DL
    CALL SET_CUR
    INC SI
    JMP PC_LOOP
PC_EXIT:
    RET
PRINT_COLOR ENDP

SET_CUR PROC
    MOV AH, 02h
    MOV BH, 0
    INT 10h
    RET
SET_CUR ENDP

PAUSE PROC
    MOV AH, 00h
    INT 16h
    RET
PAUSE ENDP

GET_USER_PTR PROC
    MOV AX, cntUsers
    MOV BX, STR_LEN
    MUL BX
    ADD DI, AX
    RET
GET_USER_PTR ENDP

GET_BOOK_PTR PROC
    MOV AX, cntBooks
    MOV BX, 21
    MUL BX
    ADD DI, AX
    RET
GET_BOOK_PTR ENDP

PRINT_NUM PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    MOV CX, 0
    MOV BX, 10
PN_LOOP:
    MOV DX, 0
    DIV BX
    PUSH DX
    INC CX
    CMP AX, 0
    JNE PN_LOOP
PN_DISP:
    POP DX
    ADD DL, '0'
    MOV AH, 02h
    INT 21h
    LOOP PN_DISP
    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_NUM ENDP

PRINT_STR_MEM PROC
    MOV AH, 09h
    LEA DX, [SI]
    INT 21h
    RET
PRINT_STR_MEM ENDP

END MAIN