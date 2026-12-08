; Filename: EXER25.ASM
; Programmer Name: Ycany Ashra T. Sanchez
; Date: 9/12/25
; Description: This assembly language program creates a College Enrollment Form
; that collects student information and displays a summary.

.MODEL small
.STACK 300h

.DATA
    ; Form headers
    header1 DB 'Cebu Institute of Technology - University',13,10,'$'
    header2 DB 'STUDENT ENROLLMENT FORM',13,10,'$'
    instruction DB 'Please enter the following information:',13,10,'$'
    
    ; Input prompts
    idPrompt DB 'Student ID Number: $'
    firstPrompt DB 'First Name: $'
    middlePrompt DB 'Middle Name: $'
    lastPrompt DB 'Last Name: $'
    addressPrompt DB 'Address: $'
    coursePrompt DB 'Course: $'
    yearPrompt DB 'Year: $'
    monthPrompt DB 'Birthday Month: $'
    dayPrompt DB 'Birthday Day: $'
    yearBdayPrompt DB 'Birthday Year: $'
    emailPrompt DB 'Email Address: $'
    
    ; Summary section headers
    summaryHeader DB 13,10,'SUMMARY',13,10,'$'
    summaryCheck DB 'Please check if all pieces of information are correct.',13,10,'$'
    
    ; Summary display labels
    idLabel DB 'ID Number: $'
    nameLabel DB 'Full Name: $'
    addressLabel DB 'Address: $'
    courseYearLabel DB 'Course & Year: $'
    birthdayLabel DB 'Birthday: $'
    emailLabel DB 'Email Address: $'
    
    ; Footer
    thankYou DB 13,10,'Thank you for enrolling at CIT-U.',13,10,'$'
    copyright DB 'Copyright 2024',13,10,'$'
    programmer DB 'Programmer: YOUR FULL NAME HERE',13,10,'$'
    
    ; Input buffers (format: max_length, actual_length, string_data)
    idBuffer DB 20, ?, 20 DUP(?)
    firstBuffer DB 30, ?, 30 DUP(?)
    middleBuffer DB 30, ?, 30 DUP(?)
    lastBuffer DB 30, ?, 30 DUP(?)
    addressBuffer DB 100, ?, 100 DUP(?)
    courseBuffer DB 20, ?, 20 DUP(?)
    yearBuffer DB 5, ?, 5 DUP(?)
    monthBuffer DB 20, ?, 20 DUP(?)
    dayBuffer DB 5, ?, 5 DUP(?)
    yearBdayBuffer DB 10, ?, 10 DUP(?)
    emailBuffer DB 50, ?, 50 DUP(?)
    
    ; Display strings
    idStr DB 20 DUP(?), '$'
    firstStr DB 30 DUP(?), '$'
    middleStr DB 30 DUP(?), '$'
    lastStr DB 30 DUP(?), '$'
    addressStr DB 100 DUP(?), '$'
    courseStr DB 20 DUP(?), '$'
    yearStr DB 5 DUP(?), '$'
    monthStr DB 20 DUP(?), '$'
    dayStr DB 5 DUP(?), '$'
    yearBdayStr DB 10 DUP(?), '$'
    emailStr DB 50 DUP(?), '$'
    
    ; Utility strings
    newLine DB 13,10,'$'
    space DB ' $'
    comma DB ', $'

.CODE
ProgramStart:
    ; Initialize data segment
    mov ax, @data
    mov ds, ax
    
    ; Display form header
    mov ah, 09h
    mov dx, OFFSET header1
    int 21h
    
    mov ah, 09h
    mov dx, OFFSET header2
    int 21h
    
    mov ah, 09h
    mov dx, OFFSET instruction
    int 21h
    
    ; Collect all input data
    call GetStudentID
    call GetFirstName
    call GetMiddleName
    call GetLastName
    call GetAddress
    call GetCourse
    call GetYear
    call GetBirthdayMonth
    call GetBirthdayDay
    call GetBirthdayYear
    call GetEmail
    
    ; Process all strings for display
    call ProcessAllStrings
    
    ; Display summary
    call DisplaySummary
    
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

; Input procedures
GetStudentID PROC
    mov ah, 09h
    mov dx, OFFSET idPrompt
    int 21h
    mov ah, 0Ah
    mov dx, OFFSET idBuffer
    int 21h
    mov ah, 09h
    mov dx, OFFSET newLine
    int 21h
    ret
GetStudentID ENDP

GetFirstName PROC
    mov ah, 09h
    mov dx, OFFSET firstPrompt
    int 21h
    mov ah, 0Ah
    mov dx, OFFSET firstBuffer
    int 21h
    mov ah, 09h
    mov dx, OFFSET newLine
    int 21h
    ret
GetFirstName ENDP

GetMiddleName PROC
    mov ah, 09h
    mov dx, OFFSET middlePrompt
    int 21h
    mov ah, 0Ah
    mov dx, OFFSET middleBuffer
    int 21h
    mov ah, 09h
    mov dx, OFFSET newLine
    int 21h
    ret
GetMiddleName ENDP

GetLastName PROC
    mov ah, 09h
    mov dx, OFFSET lastPrompt
    int 21h
    mov ah, 0Ah
    mov dx, OFFSET lastBuffer
    int 21h
    mov ah, 09h
    mov dx, OFFSET newLine
    int 21h
    ret
GetLastName ENDP

GetAddress PROC
    mov ah, 09h
    mov dx, OFFSET addressPrompt
    int 21h
    mov ah, 0Ah
    mov dx, OFFSET addressBuffer
    int 21h
    mov ah, 09h
    mov dx, OFFSET newLine
    int 21h
    ret
GetAddress ENDP

GetCourse PROC
    mov ah, 09h
    mov dx, OFFSET coursePrompt
    int 21h
    mov ah, 0Ah
    mov dx, OFFSET courseBuffer
    int 21h
    mov ah, 09h
    mov dx, OFFSET newLine
    int 21h
    ret
GetCourse ENDP

GetYear PROC
    mov ah, 09h
    mov dx, OFFSET yearPrompt
    int 21h
    mov ah, 0Ah
    mov dx, OFFSET yearBuffer
    int 21h
    mov ah, 09h
    mov dx, OFFSET newLine
    int 21h
    ret
GetYear ENDP

GetBirthdayMonth PROC
    mov ah, 09h
    mov dx, OFFSET monthPrompt
    int 21h
    mov ah, 0Ah
    mov dx, OFFSET monthBuffer
    int 21h
    mov ah, 09h
    mov dx, OFFSET newLine
    int 21h
    ret
GetBirthdayMonth ENDP

GetBirthdayDay PROC
    mov ah, 09h
    mov dx, OFFSET dayPrompt
    int 21h
    mov ah, 0Ah
    mov dx, OFFSET dayBuffer
    int 21h
    mov ah, 09h
    mov dx, OFFSET newLine
    int 21h
    ret
GetBirthdayDay ENDP

GetBirthdayYear PROC
    mov ah, 09h
    mov dx, OFFSET yearBdayPrompt
    int 21h
    mov ah, 0Ah
    mov dx, OFFSET yearBdayBuffer
    int 21h
    mov ah, 09h
    mov dx, OFFSET newLine
    int 21h
    ret
GetBirthdayYear ENDP

GetEmail PROC
    mov ah, 09h
    mov dx, OFFSET emailPrompt
    int 21h
    mov ah, 0Ah
    mov dx, OFFSET emailBuffer
    int 21h
    mov ah, 09h
    mov dx, OFFSET newLine
    int 21h
    ret
GetEmail ENDP

; String processing procedure
ProcessAllStrings PROC
    ; Process ID
    mov si, OFFSET idBuffer + 2
    mov di, OFFSET idStr
    mov cl, idBuffer + 1
    mov ch, 0
    call CopyString
    
    ; Process First Name
    mov si, OFFSET firstBuffer + 2
    mov di, OFFSET firstStr
    mov cl, firstBuffer + 1
    mov ch, 0
    call CopyString
    
    ; Process Middle Name
    mov si, OFFSET middleBuffer + 2
    mov di, OFFSET middleStr
    mov cl, middleBuffer + 1
    mov ch, 0
    call CopyString
    
    ; Process Last Name
    mov si, OFFSET lastBuffer + 2
    mov di, OFFSET lastStr
    mov cl, lastBuffer + 1
    mov ch, 0
    call CopyString
    
    ; Process Address
    mov si, OFFSET addressBuffer + 2
    mov di, OFFSET addressStr
    mov cl, addressBuffer + 1
    mov ch, 0
    call CopyString
    
    ; Process Course
    mov si, OFFSET courseBuffer + 2
    mov di, OFFSET courseStr
    mov cl, courseBuffer + 1
    mov ch, 0
    call CopyString
    
    ; Process Year
    mov si, OFFSET yearBuffer + 2
    mov di, OFFSET yearStr
    mov cl, yearBuffer + 1
    mov ch, 0
    call CopyString
    
    ; Process Birthday Month
    mov si, OFFSET monthBuffer + 2
    mov di, OFFSET monthStr
    mov cl, monthBuffer + 1
    mov ch, 0
    call CopyString
    
    ; Process Birthday Day
    mov si, OFFSET dayBuffer + 2
    mov di, OFFSET dayStr
    mov cl, dayBuffer + 1
    mov ch, 0
    call CopyString
    
    ; Process Birthday Year
    mov si, OFFSET yearBdayBuffer + 2
    mov di, OFFSET yearBdayStr
    mov cl, yearBdayBuffer + 1
    mov ch, 0
    call CopyString
    
    ; Process Email
    mov si, OFFSET emailBuffer + 2
    mov di, OFFSET emailStr
    mov cl, emailBuffer + 1
    mov ch, 0
    call CopyString
    
    ret
ProcessAllStrings ENDP

; Helper procedure to copy strings
CopyString PROC
    cmp cx, 0
    je AddTerminator
    
    CopyLoop:
        mov al, [si]
        mov [di], al
        inc si
        inc di
        loop CopyLoop
    
    AddTerminator:
        mov byte ptr [di], '$'
    ret
CopyString ENDP

; Display summary procedure
DisplaySummary PROC
    ; Display summary header
    mov ah, 09h
    mov dx, OFFSET summaryHeader
    int 21h
    
    mov ah, 09h
    mov dx, OFFSET summaryCheck
    int 21h
    
    ; ID Number
    mov ah, 09h
    mov dx, OFFSET idLabel
    int 21h
    mov ah, 09h
    mov dx, OFFSET idStr
    int 21h
    mov ah, 09h
    mov dx, OFFSET newLine
    int 21h
    
    ; Full Name (Last, First Middle format)
    mov ah, 09h
    mov dx, OFFSET nameLabel
    int 21h
    mov ah, 09h
    mov dx, OFFSET lastStr
    int 21h
    mov ah, 09h
    mov dx, OFFSET comma
    int 21h
    mov ah, 09h
    mov dx, OFFSET firstStr
    int 21h
    mov ah, 09h
    mov dx, OFFSET space
    int 21h
    mov ah, 09h
    mov dx, OFFSET middleStr
    int 21h
    mov ah, 09h
    mov dx, OFFSET newLine
    int 21h
    
    ; Address
    mov ah, 09h
    mov dx, OFFSET addressLabel
    int 21h
    mov ah, 09h
    mov dx, OFFSET addressStr
    int 21h
    mov ah, 09h
    mov dx, OFFSET newLine
    int 21h
    
    ; Course & Year
    mov ah, 09h
    mov dx, OFFSET courseYearLabel
    int 21h
    mov ah, 09h
    mov dx, OFFSET courseStr
    int 21h
    mov ah, 09h
    mov dx, OFFSET space
    int 21h
    mov ah, 09h
    mov dx, OFFSET yearStr
    int 21h
    mov ah, 09h
    mov dx, OFFSET newLine
    int 21h
    
    ; Birthday
    mov ah, 09h
    mov dx, OFFSET birthdayLabel
    int 21h
    mov ah, 09h
    mov dx, OFFSET monthStr
    int 21h
    mov ah, 09h
    mov dx, OFFSET space
    int 21h
    mov ah, 09h
    mov dx, OFFSET dayStr
    int 21h
    mov ah, 09h
    mov dx, OFFSET comma
    int 21h
    mov ah, 09h
    mov dx, OFFSET space
    int 21h
    mov ah, 09h
    mov dx, OFFSET yearBdayStr
    int 21h
    mov ah, 09h
    mov dx, OFFSET newLine
    int 21h
    
    ; Email Address
    mov ah, 09h
    mov dx, OFFSET emailLabel
    int 21h
    mov ah, 09h
    mov dx, OFFSET emailStr
    int 21h
    mov ah, 09h
    mov dx, OFFSET newLine
    int 21h
    
    ret
DisplaySummary ENDP

END ProgramStart