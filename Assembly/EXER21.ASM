; Filename: EXER21.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 9/12/25
; Description: This assembly language program will get string input and
; display the reverse of the string.

.MODEL small
.STACK 100h

.DATA
    MAXIMUM_STRING_LENGTH EQU 100                           ; Define maximum string length
    StringToReverse DB MAXIMUM_STRING_LENGTH DUP (?)       ; Buffer for input string
    ReverseString DB MAXIMUM_STRING_LENGTH DUP (?)         ; Buffer for reversed string
    InputPrompt DB 'Enter a string: $'                     ; Input prompt message
    NewLine DB 13,10,'$'                                   ; Newline string

.CODE
ProgramStart:
    ; Initialize data segment
    mov ax, @data
    mov ds, ax                          ; Set DS to point to the data segment
    
    ; Display input prompt
    mov ah, 09h                         ; DOS display string function
    mov dx, OFFSET InputPrompt
    int 21h
    
    ; Read string from keyboard
    mov ah, 3fh                         ; DOS read from handle function
    mov bx, 0                           ; Standard input handle
    mov cx, MAXIMUM_STRING_LENGTH       ; Read up to maximum number of characters
    mov dx, OFFSET StringToReverse      ; Store the string here
    int 21h                             ; Get the string
    
    ; Check if any characters were read
    and ax, ax                          ; Were any characters read?
    jz Done                             ; No, so you're done
    
    ; Prepare for string reversal
    mov cx, ax                          ; Put string length in CX (counter)
    dec cx                              ; Subtract 1 to ignore newline character
    dec cx                              ; Subtract 1 more to ignore carriage return
    
    ; Clear the reverse string buffer and set up pointers
    mov di, OFFSET ReverseString        ; Point to start of reverse buffer
    mov si, OFFSET StringToReverse      ; Point to start of input string
    add si, cx                          ; Point to the last character of input string
    dec si                              ; Adjust to last valid character

ReverseLoop:
    mov al, [si]                        ; Get character from end of input string
    mov [di], al                        ; Store character at start of reverse buffer
    dec si                              ; Move backward in input string
    inc di                              ; Move forward in reverse buffer
    loop ReverseLoop                    ; Continue until all characters copied
    
    ; Add string terminator for DOS display
    mov byte ptr [di], '$'              ; Add '$' terminator for DOS string function
    
    ; Display reversed string using DOS string function
    mov ah, 09h                         ; DOS display string function
    mov dx, OFFSET ReverseString        ; Print this string
    int 21h                             ; Print the reversed string
    
    ; Add final newline
    mov ah, 09h
    mov dx, OFFSET NewLine
    int 21h

Done:
    mov ah, 4ch                         ; DOS terminate program function
    int 21h                             ; Terminate the program

END ProgramStart