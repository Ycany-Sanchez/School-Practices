; Filename: EXER24.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 9/12/25
; Description: This assembly language program asks for first name, middle name,
; and family name, then displays a greeting message with the full name.

.MODEL small
.STACK 200h

.DATA
    ; Program title
    titlA DB 'REGISTRATION FORM',13,10,'$'
    
    ; Input prompts
    firstPrompt DB 'Enter First Name: $'
    middlePrompt DB 'Enter Middle Name: $'
    familyPrompt DB 'Enter Family Name: $'
    
    ; Output message parts
    helloMsg DB 'Hello, $'
    exclamation DB '!',13,10,'$'
    
    ; Input buffers (using DOS buffered input format)
    ; Format: max_length, actual_length, string_data
    firstNameBuffer DB 50, ?, 50 DUP(?)
    middleNameBuffer DB 50, ?, 50 DUP(?)
    familyNameBuffer DB 50, ?, 50 DUP(?)
    
    ; Formatted strings for display
    firstName DB 50 DUP(?), '$'
    middleName DB 50 DUP(?), '$'
    familyName DB 50 DUP(?), '$'
    
    ; Utility
    newLine DB 13,10,'$'
    space DB ' $'

.CODE
ProgramStart:
    ; Initialize data segment
    mov ax, @data
    mov ds, ax
    
    ; Display title
    mov ah, 09h
    mov dx, OFFSET titlA
    int 21h
    
    ; Get first name
    mov ah, 09h
    mov dx, OFFSET firstPrompt
    int 21h
    
    mov ah, 0Ah                     ; DOS buffered input function
    mov dx, OFFSET firstNameBuffer
    int 21h
    
    mov ah, 09h                     ; Add newline
    mov dx, OFFSET newLine
    int 21h
    
    ; Get middle name
    mov ah, 09h
    mov dx, OFFSET middlePrompt
    int 21h
    
    mov ah, 0Ah                     ; DOS buffered input function
    mov dx, OFFSET middleNameBuffer
    int 21h
    
    mov ah, 09h                     ; Add newline
    mov dx, OFFSET newLine
    int 21h
    
    ; Get family name
    mov ah, 09h
    mov dx, OFFSET familyPrompt
    int 21h
    
    mov ah, 0Ah                     ; DOS buffered input function
    mov dx, OFFSET familyNameBuffer
    int 21h
    
    mov ah, 09h                     ; Add newline
    mov dx, OFFSET newLine
    int 21h
    
    ; Process first name for display
    call ProcessFirstName
    
    ; Process middle name for display
    call ProcessMiddleName
    
    ; Process family name for display
    call ProcessFamilyName
    
    ; Display greeting message
    mov ah, 09h
    mov dx, OFFSET helloMsg
    int 21h
    
    ; Display first name
    mov ah, 09h
    mov dx, OFFSET firstName
    int 21h
    
    ; Display space
    mov ah, 09h
    mov dx, OFFSET space
    int 21h
    
    ; Display middle name
    mov ah, 09h
    mov dx, OFFSET middleName
    int 21h
    
    ; Display space
    mov ah, 09h
    mov dx, OFFSET space
    int 21h
    
    ; Display family name
    mov ah, 09h
    mov dx, OFFSET familyName
    int 21h
    
    ; Display exclamation
    mov ah, 09h
    mov dx, OFFSET exclamation
    int 21h
    
    ; Exit program
    mov ah, 4ch
    int 21h

; Procedure to process first name
ProcessFirstName PROC
    mov si, OFFSET firstNameBuffer + 2  ; Point to actual string data
    mov di, OFFSET firstName            ; Point to display buffer
    mov cl, firstNameBuffer + 1         ; Get actual length
    mov ch, 0                           ; Clear upper byte
    
    CopyFirst:
        mov al, [si]                    ; Get character
        mov [di], al                    ; Store character
        inc si                          ; Next source
        inc di                          ; Next destination
        loop CopyFirst                  ; Continue for all characters
    
    mov byte ptr [di], '$'              ; Add string terminator
    ret
ProcessFirstName ENDP

; Procedure to process middle name
ProcessMiddleName PROC
    mov si, OFFSET middleNameBuffer + 2 ; Point to actual string data
    mov di, OFFSET middleName           ; Point to display buffer
    mov cl, middleNameBuffer + 1        ; Get actual length
    mov ch, 0                           ; Clear upper byte
    
    CopyMiddle:
        mov al, [si]                    ; Get character
        mov [di], al                    ; Store character
        inc si                          ; Next source
        inc di                          ; Next destination
        loop CopyMiddle                 ; Continue for all characters
    
    mov byte ptr [di], '$'              ; Add string terminator
    ret
ProcessMiddleName ENDP

; Procedure to process family name
ProcessFamilyName PROC
    mov si, OFFSET familyNameBuffer + 2 ; Point to actual string data
    mov di, OFFSET familyName           ; Point to display buffer
    mov cl, familyNameBuffer + 1        ; Get actual length
    mov ch, 0                           ; Clear upper byte
    
    CopyFamily:
        mov al, [si]                    ; Get character
        mov [di], al                    ; Store character
        inc si                          ; Next source
        inc di                          ; Next destination
        loop CopyFamily                 ; Continue for all characters
    
    mov byte ptr [di], '$'              ; Add string terminator
    ret
ProcessFamilyName ENDP

END ProgramStart