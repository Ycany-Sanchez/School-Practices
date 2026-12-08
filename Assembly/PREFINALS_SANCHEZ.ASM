; CIT-U AIR CONDITION UNIT CONTROL SYSTEM
; Filename: PREFINAL_SANCHEZ.ASM
; Programmer: Ycany Ashra T. Sanchez

.model small
.stack 100h
.data


    header1    db 'CIT-U AIR CONDITION UNIT', '$'
    header2    db 'Programmer: Ycany Ashra T. Sanchez', '$' 
    welcome     db 'WELCOME!', '$'
    menu  db 'MAIN MENU STATUS', '$'
    exit_text    db 'Thank you. Be cool always!', '$'
    input_prompt      db 'Enter choice: ', '$'
    
  
label_1_pwr   db '1 Power:    $'
label_2_swing db '2 Swing:    $'
label_3_quiet db '3 Quiet:    $'

label_4_eco   db '4 Eco Mode: $'
label_5_fan   db '5 Fan:      $'
label_6_cool  db '6 Cool:     $'

label_7_turbo db '7 Turbo:    $'
label_8_timer db '8 Timer:    $'
label_9_sleep db '9 Sleep:    $'
label_0_exit  db '0 Exit$'


    text_on      db 'On $'
    text_off     db 'Off$'
    
  
    error_input   db 'INPUT ERROR!$'
    error_pwr     db 'Power is Off!$'
    blank_error   db '                 $' 


    power_state   db 0
    swing_state db 0
    quiet_state db 0
    eco_state   db 0
    fan_state   db 0
    cool_state  db 0
    turbo_state db 0
    timer_state db 0
    sleep_state db 0

.code
main proc
    ; Initialize Segments
    mov ax, @data
    mov ds, ax
    mov es, ax 

    ; Set Video Mode 80x25
    mov ax, 0003h
    int 10h

program_loop:
    call clear_screen
    call draw_interface

    ; Move cursor for input
    mov ah, 02h
    mov bh, 00h
    mov dh, 14
    mov dl, 14
    int 10h

    ; Read input with echo
    mov ah, 01h     ; DOS function: input char with echo
    int 21h
; AL now contains the pressed key
    
    ; ----------------------------------------------------------------
    ; INPUT LOGIC (Using JMP to fix "Out of Range" errors)
    ; ----------------------------------------------------------------
    
    cmp al, '0'
    jne check_1
    jmp exit_program

check_1:
    cmp al, '1'
    jne check_pwr_status
    jmp toggle_power_action

check_pwr_status:
    ; If Power is NOT 1 (On), jump to error
    cmp power_state, 1
    je check_others
    jmp handle_power_off_error

check_others:
    cmp al, '2'
    jne try_3
    jmp act_swing
try_3:
    cmp al, '3'
    jne try_4
    jmp act_quiet
try_4:
    cmp al, '4'
    jne try_5
    jmp act_eco
try_5:
    cmp al, '5'
    jne try_6
    jmp act_fan
try_6:
    cmp al, '6'
    jne try_7
    jmp act_cool
try_7:
    cmp al, '7'
    jne try_8
    jmp act_turbo
try_8:
    cmp al, '8'
    jne try_9
    jmp act_timer
try_9:
    cmp al, '9'
    jne invalid_input_jmp
    jmp act_sleep

invalid_input_jmp:
    jmp handle_input_error

    ; ----------------------------------------------------------------
    ; ACTIONS
    ; ----------------------------------------------------------------
toggle_power_action:
    xor power_state, 1
    cmp power_state, 0
    jne reloop
    ; Reset all if power off
    mov swing_state, 0
    mov quiet_state, 0
    mov eco_state, 0
    mov fan_state, 0
    mov cool_state, 0
    mov turbo_state, 0
    mov timer_state, 0
    mov sleep_state, 0
    jmp reloop

act_swing: xor swing_state, 1
           jmp reloop
act_quiet: xor quiet_state, 1
           jmp reloop
act_eco:   xor eco_state, 1
           jmp reloop
act_fan:   xor fan_state, 1
           jmp reloop
act_cool:  xor cool_state, 1
           jmp reloop
act_turbo: xor turbo_state, 1
           jmp reloop
act_timer: xor timer_state, 1
           jmp reloop
act_sleep: xor sleep_state, 1
           jmp reloop

reloop:
    jmp program_loop

    ; ----------------------------------------------------------------
    ; ERROR HANDLERS
    ; ----------------------------------------------------------------
handle_input_error:
    call blink_input_error
    jmp reloop

handle_power_off_error:
    call blink_power_error
    jmp reloop

exit_program:
    call clear_screen
    mov ah, 02h
    mov dh, 12
    mov dl, 28
    int 10h
    
    mov ah, 09h
    lea dx, exit_text
    int 21h
    
    mov ah, 4ch
    int 21h
main endp


draw_interface proc

    mov dh, 1
    mov dl, 28
    call move_cursor
    lea dx, header1
    call print_str
    
    mov dh, 2
    mov dl, 25
    call move_cursor
    lea dx, header2
    call print_str
    
    mov dh, 4
    mov dl, 35
    call move_cursor
    lea dx, welcome
    call print_str
    
    mov dh, 6
    mov dl, 31
    call move_cursor
    lea dx, menu
    call print_str

    mov dh, 14
    mov dl, 0
    call move_cursor
    lea dx, input_prompt
    call print_str

    ; --- COLUMN 1 ---
    ; 1 Power
    mov dh, 8
    mov dl, 2
    call move_cursor
    lea dx, label_1_pwr
    call print_str
    mov al, power_state
    call print_status

    ; 2 Swing
    mov dh, 9
    mov dl, 2
    call move_cursor
    lea dx, label_2_swing
    call print_str
    mov al, swing_state
    call print_status

    ; 3 Quiet
    mov dh, 10
    mov dl, 2
    call move_cursor
    lea dx, label_3_quiet
    call print_str
    mov al, quiet_state
    call print_status

    ; --- COLUMN 2 ---
    ; 4 Eco
    mov dh, 8
    mov dl, 28
    call move_cursor
    lea dx, label_4_eco
    call print_str
    mov al, eco_state
    call print_status

    ; 5 Fan
    mov dh, 9
    mov dl, 28
    call move_cursor
    lea dx, label_5_fan
    call print_str
    mov al, fan_state
    call print_status

    ; 6 Cool
    mov dh, 10
    mov dl, 28
    call move_cursor
    lea dx, label_6_cool
    call print_str
    mov al, cool_state
    call print_status

    ; --- COLUMN 3 ---
    ; 7 Turbo
    mov dh, 8
    mov dl, 54
    call move_cursor
    lea dx, label_7_turbo
    call print_str
    mov al, turbo_state
    call print_status

    ; 8 Timer
    mov dh, 9
    mov dl, 54
    call move_cursor
    lea dx, label_8_timer
    call print_str
    mov al, timer_state
    call print_status

    ; 9 Sleep
    mov dh, 10
    mov dl, 54
    call move_cursor
    lea dx, label_9_sleep
    call print_str
    mov al, sleep_state
    call print_status

    ; 0 Exit
    mov dh, 8
    mov dl, 72
    call move_cursor
    lea dx, label_0_exit
    call print_str

    ret
draw_interface endp

print_status proc
    push ax
    push bx
    push cx
    push dx
    
    ; Move cursor 1 space right
    mov ah, 09h
    mov al, ' '
    mov bh, 0
    mov cx, 1
    mov bl, 07h
    int 10h
    
    ; Advance cursor manually
    mov ah, 03h
    int 10h
    inc dl
    mov ah, 02h
    int 10h

    ; Restore AL (State)
    mov bp, sp
    mov al, [bp+6] ; Stack trick or just use a variable. 
    ; SIMPLER WAY: Just use the variable passed in AL before pushes?
    ; Actually, AL was pushed at start. Let's use global registers or variable check.
    ; To be safe, let's just check the register AL that was passed.
    ; But wait, I pushed AX. Let's pop and push to peek, or just use logic.
    ; Let's re-pop AX into a different reg to check.
    
    pop dx ; Pop DX
    pop cx ; Pop CX
    pop bx ; Pop BX
    pop ax ; Pop AX (Original State)
    
    push ax ; Save again
    push bx
    push cx
    push dx

    cmp al, 1
    je show_on

show_off:
    mov bl, 0ch ; Light Red
    lea dx, text_off
    jmp do_print_color

show_on:
    mov bl, 0ah ; Light Green
    lea dx, text_on

do_print_color:
    mov si, dx
print_char_loop:
    lodsb
    cmp al, '$'
    je end_print_status
    
    mov ah, 09h
    mov cx, 1
    mov bh, 00h
    int 10h
    
    mov ah, 03h
    int 10h
    inc dl
    mov ah, 02h
    int 10h
    jmp print_char_loop

end_print_status:
    pop dx
    pop cx
    pop bx
    pop ax
    ret
print_status endp

blink_input_error proc
    mov cx, 4
blink_l1:
    mov dh, 16
    mov dl, 15
    call move_cursor

    lea si, error_input
    mov bl, 0cfh ; Red Background

    push cx                 ; <-- preserve blink counter
    call print_colored_string_manual
    pop cx                  ; <-- restore it

    call delay

    mov dh, 16
    mov dl, 15
    call move_cursor
    lea dx, blank_error
    call print_str

    call delay
    loop blink_l1

    ; after blinking, reset input cursor so user can type again
    call reset_input_cursor
    ret
blink_input_error endp  

blink_power_error proc
    mov cx, 2
blink_l2:
    mov dh, 16
    mov dl, 15
    call move_cursor

    lea si, error_pwr
    mov bl, 04h ; Red Text

    push cx
    call print_colored_string_manual
    pop cx

    call delay

    mov dh, 16
    mov dl, 15
    call move_cursor
    lea dx, blank_error
    call print_str
    call delay
    loop blink_l2

    call reset_input_cursor
    ret
blink_power_error endp

reset_input_cursor proc
    mov ah, 02h
    mov bh, 00h
    mov dh, 14      ; row of "Enter choice:"
    mov dl, 14      ; column (after prompt)
    int 10h
    ret
reset_input_cursor endp

print_colored_string_manual proc
    push si
pc_loop:
    lodsb
    cmp al, '$'
    je pc_done

    ; Set color and print the character in AL
    mov ah, 09h
    mov bh, 0
    mov cx, 1
    int 10h           ; Write character in AL

    ; Advance cursor manually
    mov ah, 03h
    int 10h
    inc dl
    mov ah, 02h
    int 10h

    jmp pc_loop
pc_done:
    pop si
    ret
print_colored_string_manual endp

move_cursor proc
    mov ah, 02h
    mov bh, 00h
    int 10h
    ret
move_cursor endp

print_str proc
    mov ah, 09h
    int 21h
    ret
print_str endp

clear_screen proc
    mov ax, 0600h
    mov bh, 1fh     ; Blue BG, White Text
    mov cx, 0000h
    mov dx, 184fh
    int 10h
    ret
clear_screen endp

delay proc
    push cx
    push dx
    mov cx, 04h
del_loopo:
    mov dx, 0ffffh
del_loopi:
    dec dx
    jnz del_loopi
    loop del_loopo
    pop dx
    pop cx
    ret
delay endp

end main