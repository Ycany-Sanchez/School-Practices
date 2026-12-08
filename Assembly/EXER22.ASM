; Filename: EXER22.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 9/12/25
; Description: This assembly language program asks user to input 3 characters
; and displays each character on its own line.

.MODEL small
.STACK 100h

.DATA
    ; Input prompts
    prompt1 DB 'Enter first character: $'
    prompt2 DB 'Enter second character: $'
    prompt3 DB 'Enter third character: $'
    
    ; Output messages
    output1 DB 13,10,'The first character is $'
    output2 DB 13,10,'The second character is $'
    output3 DB 13,10,'The third character is $'
    
    ; Period and newline for formatting
    period DB '.$'
    newLine DB 13,10,'$'
    
    ; Variables to store characters
    char1 DB ?
    char2 DB ?
    char3 DB ?

.CODE
ProgramStart:
    ; Initialize data segment
    mov ax, @data
    mov ds, ax
    
    ; Get first character
    mov ah, 09h                     ; Display string function
    mov dx, OFFSET prompt1
    int 21h
    
    mov ah, 01h                     ; Read character function
    int 21h
    mov char1, al                   ; Store first character
    
    mov ah, 09h                     ; Add newline
    mov dx, OFFSET newLine
    int 21h
    
    ; Get second character
    mov ah, 09h                     ; Display string function
    mov dx, OFFSET prompt2
    int 21h
    
    mov ah, 01h                     ; Read character function
    int 21h
    mov char2, al                   ; Store second character
    
    mov ah, 09h                     ; Add newline
    mov dx, OFFSET newLine
    int 21h
    
    ; Get third character
    mov ah, 09h                     ; Display string function
    mov dx, OFFSET prompt3
    int 21h
    
    mov ah, 01h                     ; Read character function
    int 21h
    mov char3, al                   ; Store third character
    
    ; Display first character result
    mov ah, 09h
    mov dx, OFFSET output1
    int 21h
    
    mov ah, 02h                     ; Display character function
    mov dl, char1
    int 21h
    
    mov ah, 09h                     ; Display period
    mov dx, OFFSET period
    int 21h
    
    ; Display second character result
    mov ah, 09h
    mov dx, OFFSET output2
    int 21h
    
    mov ah, 02h                     ; Display character function
    mov dl, char2
    int 21h
    
    mov ah, 09h                     ; Display period
    mov dx, OFFSET period
    int 21h
    
    ; Display third character result
    mov ah, 09h
    mov dx, OFFSET output3
    int 21h
    
    mov ah, 02h                     ; Display character function
    mov dl, char3
    int 21h
    
    mov ah, 09h                     ; Display period
    mov dx, OFFSET period
    int 21h
    
    ; Add final newline
    mov ah, 09h
    mov dx, OFFSET newLine
    int 21h
    
    ; Exit program
    mov ah, 4ch                     ; DOS terminate program function
    int 21h

END ProgramStart