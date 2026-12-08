; Filename: stackMachineArchitecture.asm
; Stack Machine multiplication program
; Name: Ycany Ashra T. Sanchez
; Date: 11/28/2025

.model small
.stack 100h

.data
    msg1 db 'Enter initial prod: $'
    msg2 db 13,10,'Enter starting i: $'
    msg3 db 13,10,'Enter n: $'
    msg4 db 13,10,'Final prod = $'

    prod dw ?
    i    dw ?
    n    dw ?

    inbuff db 6,0,6 dup(?)

.code
main proc
    MOV ax, @data
    MOV ds, ax

; clear screen
    MOV ah, 06h    
    MOV al, 0       
    MOV bh, 07h     
    MOV cx, 0      
    MOV dx, 184Fh  
    INT 10h

    MOV ah, 02h      
    MOV bh, 0        
    MOV dh, 0       
    MOV dl, 0       
    INT 10h


; input
    MOV dx, offset msg1
    MOV ah, 09h
    INT 21h
  
    CALL input_number
    MOV prod, ax

    MOV dx, offset msg2
    MOV ah, 09h
    INT 21h

    CALL input_number
    MOV i, ax

    MOV dx, offset msg3
    MOV ah, 09h
    INT 21h

    CALL input_number
    MOV n, ax

; loop algorithm
while_loop:
    MOV ax, i
    PUSH ax

    MOV ax, n
    PUSH ax

    POP bx
    POP ax
    CMP ax, bx
    JG endwhile

    MOV ax, prod
    PUSH ax

    MOV ax, i
    PUSH ax

    POP bx
    POP ax
    MUL bx

    MOV prod, ax

    MOV ax, i
    PUSH ax

    MOV ax, 1
    PUSH ax

    POP bx
    POP ax
    ADD ax, bx

    MOV i, ax

    JMP while_loop

endwhile:

;result output
    MOV dx, offset msg4
    MOV ah, 09h
    INT 21h

    MOV ax, prod
    CALL print_number

    MOV ax, 4c00h
    INT 21h
main endp

;user input variable
input_number proc
    MOV dx, offset inbuff
    MOV ah, 0ah
    INT 21h

    MOV si, offset inbuff+2
    MOV cl, inbuff+1
    XOR ax, ax

read_loop:
    MOV bl, [si]
    CMP bl, 13
    JE done
    SUB bl, '0'

    MOV dx, ax
    MOV ax, 10
    MUL dx

    ADD ax, bx

    INC si
    LOOP read_loop

done:
    RET
input_number endp

print_number proc
    MOV bx, 10
    XOR cx, cx

pn1:
    XOR dx, dx
    DIV bx
    PUSH dx
    INC cx
    CMP ax, 0
    JNE pn1

pn2:
    POP dx
    ADD dl, '0'
    MOV ah, 02h
    INT 21h
    LOOP pn2

    RET
print_number endp

end main