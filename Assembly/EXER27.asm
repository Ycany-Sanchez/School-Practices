; Filename: EXER27.asm
; Name: Ycany Ashra T. Sanchez
; Date: 9/12/25
; Vehicle application form

.MODEL small
.STACK 200h
.DATA
    university DB 'Cebu Institute of Technology - University', 0Dh, 0Ah, '$'
    form_title DB 'VEHICLE STICKER APPLICATION FORM', 0Dh, 0Ah, '$'
    enter_info DB 'Please enter the needed information:', 0Dh, 0Ah, '$'
    newline DB 0Dh, 0Ah, '$'
    
    ; Input prompts
    personnel_type_prompt DB 'Personnel Type: $'
    name_prompt DB 'Name of Applicant/Driver: $'
    mobile_number_prompt DB 'Mobile Number: $'
    vehicle_brand_prompt DB 'Vehicle Make(s)/Brand: $'
    vehicle_color_prompt DB 'Vehicle Color: $'
    vehicle_sticker_type_prompt DB 'Vehicle Sticker Type: $'
    id_number_prompt DB 'ID Number: $'
    address_prompt DB 'Address: $'
    plate_number_prompt DB 'Plate Number: $'
    vehicle_type_prompt DB 'Vehicle Type: $'
    
    ; Input buffers
    personnel_type DB 50, 0, 50 DUP('$')
    applicant_name DB 100, 0, 100 DUP('$')
    mobile_number DB 20, 0, 20 DUP('$')
    vehicle_brand DB 50, 0, 50 DUP('$')
    vehicle_color DB 20, 0, 20 DUP('$')
    vehicle_sticker_type DB 30, 0, 30 DUP('$')
    id_number DB 50, 0, 50 DUP('$')
    address DB 100, 0, 100 DUP('$')
    plate_number DB 20, 0, 20 DUP('$')
    vehicle_type DB 50, 0, 50 DUP('$')
    
    summary DB 'SUMMARY', 0Dh, 0Ah, '$'
    thank_you_msg DB 'Thank you!$'
    
    ; Form display strings
    form_header1 DB 'Cebu Institute of Technology - University$'
    form_header2 DB 'VEHICLE STICKER APPLICATION FORM$'
    form_header3 DB 'Please fill out form below.$'
    
    ; Field labels for display
    lbl_personnel DB 'Personnel Type:$'
    lbl_sticker DB 'Vehicle Sticker Type:$'
    lbl_name DB 'Name of Applicant/Driver:$'
    lbl_id DB 'ID Number:$'
    lbl_mobile DB 'Mobile Number:$'
    lbl_address DB 'Address:$'
    lbl_brand DB 'Vehicle Make(s)/Brand:$'
    lbl_plate DB 'Plate Number:$'
    lbl_color DB 'Vehicle Color:$'
    lbl_vtype DB 'Vehicle Type:$'
    
    submit_btn DB 'SUBMIT$'
    copyright_txt DB 'Copyright 2025 YCANY ASHRA T. SANCHEZ$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; Display initial prompts
    MOV AH, 09h
    LEA DX, newline
    INT 21h
    LEA DX, university
    INT 21h
    LEA DX, form_title
    INT 21h
    LEA DX, enter_info
    INT 21h
    LEA DX, newline
    INT 21h

    ; Collect all inputs
    LEA DX, personnel_type_prompt
    LEA BX, personnel_type
    CALL GetStringInput
    
    LEA DX, name_prompt
    LEA BX, applicant_name
    CALL GetStringInput
    
    LEA DX, mobile_number_prompt
    LEA BX, mobile_number
    CALL GetStringInput
    
    LEA DX, vehicle_brand_prompt
    LEA BX, vehicle_brand
    CALL GetStringInput
    
    LEA DX, vehicle_color_prompt
    LEA BX, vehicle_color
    CALL GetStringInput
    
    LEA DX, vehicle_sticker_type_prompt
    LEA BX, vehicle_sticker_type
    CALL GetStringInput
    
    LEA DX, id_number_prompt
    LEA BX, id_number
    CALL GetStringInput
    
    LEA DX, address_prompt
    LEA BX, address
    CALL GetStringInput
    
    LEA DX, plate_number_prompt
    LEA BX, plate_number
    CALL GetStringInput
    
    LEA DX, vehicle_type_prompt
    LEA BX, vehicle_type
    CALL GetStringInput

    MOV AH, 09h
    LEA DX, newline
    INT 21h
    LEA DX, summary
    INT 21h

    ; Clear screen and draw form
    MOV AH, 00h
    MOV AL, 03h
    INT 10h

    CALL DrawForm
    MOV AH, 01h
    INT 21h
    MOV AH, 4Ch
    INT 21h
MAIN ENDP

GetStringInput PROC
    MOV AH, 09h
    INT 21h
    MOV AH, 0Ah
    MOV DX, BX
    INT 21h
    
    ; Add string terminator
    PUSH SI
    MOV SI, BX
    MOV CL, [SI+1]
    MOV CH, 0
    ADD SI, 2
    ADD SI, CX
    MOV BYTE PTR [SI], '$'
    POP SI
    
    MOV AH, 09h
    LEA DX, newline
    INT 21h
    RET
GetStringInput ENDP

DrawForm PROC
    ; Top border
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 1
    MOV DL, 3
    INT 10h
    MOV AH, 09h
    MOV AL, ' '
    MOV BH, 0
    MOV BL, 44h
    MOV CX, 74
    INT 10h

    ; Draw red header (rows 2-4)
    MOV DH, 2
HeaderRows:
    MOV AH, 02h
    MOV BH, 0
    MOV DL, 3
    INT 10h
    MOV AH, 09h
    MOV AL, ' '
    MOV BH, 0
    MOV BL, 4Fh
    MOV CX, 74
    INT 10h
    INC DH
    CMP DH, 5
    JL HeaderRows

    ; Header text
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 2
    MOV DL, 19
    INT 10h
    MOV AH, 09h
    LEA DX, form_header1
    INT 21h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 3
    MOV DL, 23
    INT 10h
    MOV AH, 09h
    LEA DX, form_header2
    INT 21h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 4
    MOV DL, 3
    INT 10h
    MOV AH, 09h
    MOV AL, ' '
    MOV BH, 0
    MOV BL, 4Eh
    MOV CX, 74
    INT 10h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 4
    MOV DL, 26
    INT 10h
    MOV AH, 09h
    LEA DX, form_header3
    INT 21h

    ; White form area
    MOV DH, 5
WhiteRows:
    MOV AH, 02h
    MOV BH, 0
    MOV DL, 3
    INT 10h
    MOV AH, 09h
    MOV AL, ' '
    MOV BH, 0
    MOV BL, 70h
    MOV CX, 74
    INT 10h
    INC DH
    CMP DH, 22
    JL WhiteRows

    ; Display form fields
    CALL DisplayRow7
    CALL DisplayRow9
    CALL DisplayRow11
    CALL DisplayRow13
    CALL DisplayRow15
    
    ; Submit button
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 17
    MOV DL, 33
    INT 10h
    MOV AH, 09h
    MOV AL, ' '
    MOV BH, 0
    MOV BL, 4Eh
    MOV CX, 10
    INT 10h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 17
    MOV DL, 35
    INT 10h
    MOV AH, 09h
    LEA DX, submit_btn
    INT 21h
    
    ; Copyright
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 19
    MOV DL, 20
    INT 10h
    MOV AH, 09h
    LEA DX, copyright_txt
    INT 21h

    ; Thank you in yellow
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 23
    MOV DL, 35
    INT 10h
    MOV SI, OFFSET thank_you_msg
ThankYouLoop:
    MOV AL, [SI]
    CMP AL, '$'
    JE ThankYouDone
    MOV AH, 09h
    MOV BH, 0
    MOV BL, 0Eh
    MOV CX, 1
    INT 10h
    INC SI
    MOV AH, 03h
    MOV BH, 0
    INT 10h
    MOV AH, 02h
    INC DL
    INT 10h
    JMP ThankYouLoop
ThankYouDone:
    RET
DrawForm ENDP

DisplayRow7 PROC
    ; Row 7: Personnel Type and Vehicle Sticker Type
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 7
    MOV DL, 5
    INT 10h
    MOV AH, 09h
    LEA DX, lbl_personnel
    INT 21h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 7
    MOV DL, 21
    INT 10h
    MOV AH, 09h
    MOV AL, ' '
    MOV BH, 0
    MOV BL, 70h
    MOV CX, 15
    INT 10h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 7
    MOV DL, 22
    INT 10h
    MOV AH, 09h
    LEA DX, personnel_type
    ADD DX, 2
    INT 21h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 7
    MOV DL, 36
    INT 10h
    MOV AH, 09h
    MOV AL, ' '
    MOV BH, 0
    MOV BL, 4Fh
    MOV CX, 3
    INT 10h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 7
    MOV DL, 37
    INT 10h
    MOV AH, 09h
    MOV AL, 'V'
    MOV BH, 0
    MOV BL, 4Fh
    MOV CX, 1
    INT 10h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 7
    MOV DL, 41
    INT 10h
    MOV AH, 09h
    LEA DX, lbl_sticker
    INT 21h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 7
    MOV DL, 63
    INT 10h
    MOV AH, 09h
    LEA DX, vehicle_sticker_type
    ADD DX, 2
    INT 21h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 7
    MOV DL, 71
    INT 10h
    MOV AH, 09h
    MOV AL, ' '
    MOV BH, 0
    MOV BL, 4Fh
    MOV CX, 3
    INT 10h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 7
    MOV DL, 72
    INT 10h
    MOV AH, 09h
    MOV AL, 'V'
    MOV BH, 0
    MOV BL, 4Fh
    MOV CX, 1
    INT 10h
    RET
DisplayRow7 ENDP

DisplayRow9 PROC
    ; Row 9: Name and ID Number
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 9
    MOV DL, 5
    INT 10h
    MOV AH, 09h
    LEA DX, lbl_name
    INT 21h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 9
    MOV DL, 31
    INT 10h
    MOV AH, 09h
    LEA DX, applicant_name
    ADD DX, 2
    INT 21h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 9
    MOV DL, 50
    INT 10h
    MOV AH, 09h
    LEA DX, lbl_id
    INT 21h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 9
    MOV DL, 61
    INT 10h
    MOV AH, 09h
    LEA DX, id_number
    ADD DX, 2
    INT 21h
    RET
DisplayRow9 ENDP

DisplayRow11 PROC
    ; Row 11: Mobile and Address
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 11
    MOV DL, 5
    INT 10h
    MOV AH, 09h
    LEA DX, lbl_mobile
    INT 21h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 11
    MOV DL, 20
    INT 10h
    MOV AH, 09h
    LEA DX, mobile_number
    ADD DX, 2
    INT 21h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 11
    MOV DL, 41
    INT 10h
    MOV AH, 09h
    LEA DX, lbl_address
    INT 21h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 11
    MOV DL, 50
    INT 10h
    MOV AH, 09h
    LEA DX, address
    ADD DX, 2
    INT 21h
    RET
DisplayRow11 ENDP

DisplayRow13 PROC
    ; Row 13: Brand and Plate
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 13
    MOV DL, 5
    INT 10h
    MOV AH, 09h
    LEA DX, lbl_brand
    INT 21h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 13
    MOV DL, 28
    INT 10h
    MOV AH, 09h
    LEA DX, vehicle_brand
    ADD DX, 2
    INT 21h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 13
    MOV DL, 45
    INT 10h
    MOV AH, 09h
    LEA DX, lbl_plate
    INT 21h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 13
    MOV DL, 59
    INT 10h
    MOV AH, 09h
    LEA DX, plate_number
    ADD DX, 2
    INT 21h
    RET
DisplayRow13 ENDP

DisplayRow15 PROC
    ; Row 15: Color and Vehicle Type
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 15
    MOV DL, 5
    INT 10h
    MOV AH, 09h
    LEA DX, lbl_color
    INT 21h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 15
    MOV DL, 20
    INT 10h
    MOV AH, 09h
    LEA DX, vehicle_color
    ADD DX, 2
    INT 21h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 15
    MOV DL, 36
    INT 10h
    MOV AH, 09h
    MOV AL, ' '
    MOV BH, 0
    MOV BL, 4Fh
    MOV CX, 3
    INT 10h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 15
    MOV DL, 37
    INT 10h
    MOV AH, 09h
    MOV AL, 'V'
    MOV BH, 0
    MOV BL, 4Fh
    MOV CX, 1
    INT 10h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 15
    MOV DL, 41
    INT 10h
    MOV AH, 09h
    LEA DX, lbl_vtype
    INT 21h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 15
    MOV DL, 55
    INT 10h
    MOV AH, 09h
    LEA DX, vehicle_type
    ADD DX, 2
    INT 21h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 15
    MOV DL, 71
    INT 10h
    MOV AH, 09h
    MOV AL, ' '
    MOV BH, 0
    MOV BL, 4Fh
    MOV CX, 3
    INT 10h
    
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 15
    MOV DL, 72
    INT 10h
    MOV AH, 09h
    MOV AL, 'V'
    MOV BH, 0
    MOV BL, 4Fh
    MOV CX, 1
    INT 10h
    RET
DisplayRow15 ENDP

END MAIN