; Filename: generalRegisterArchitecture.asm
; General Register Program multiplication program
; Name: Ycany Ashra T. Sanchez
; Date: 11/28/2025


.model small
.stack 100h

.data
    prod dw ?
    i dw ?
    n dw ?
    buffer db 6,?,6 dup(?) 
    msg1 db 'Enter initial prod: $'
    msg2 db 13,10,'Enter starting i: $'
    msg3 db 13,10,'Enter n: $'
    msg4 db 13,10,'Result: $'
    newline db 13,10,'$'

.code
main proc
    MOV ax,@data
    MOV ds,ax

    ; Clear screen and reset cursor
    MOV ax,0600h
    MOV bh,07h
    MOV cx,0
    MOV dx,184fh
    INT 10h

    MOV ah, 02h      
    MOV bh, 0        
    MOV dh, 0       
    MOV dl, 0       
    INT 10h

    ; Input prod
    LEA dx,msg1
    MOV ah,09h
    INT 21h
    LEA dx,buffer
    MOV ah,0Ah
    INT 21h
    CALL ReadNumber
    MOV prod,ax

    ; Input i
    LEA dx,msg2
    MOV ah,09h
    INT 21h
    LEA dx,buffer
    MOV ah,0Ah
    INT 21h
    CALL ReadNumber
    MOV i,ax

    ; Input n
    LEA dx,msg3
    MOV ah,09h
    INT 21h
    LEA dx,buffer
    MOV ah,0Ah
    INT 21h
    CALL ReadNumber
    MOV n,ax


    MOV ax,i
    CMP ax,n
    JLE continue    

    MOV bx,n
    MOV n,ax
    MOV i,bx
    
continue:

while:
    MOV ax,i
    CMP ax,n
    JG endwhile

    MOV ax,prod
    MOV bx,i
    MUL bx
    MOV prod,ax

    MOV ax,i
    ADD ax,1
    MOV i,ax

    JMP while
endwhile:

    ; Display result
    LEA dx,msg4
    MOV ah,09h
    INT 21h
    
    MOV ax,prod
    CALL PrintNumber

    ; End program
    MOV ah,4Ch
    INT 21h

main endp

ReadNumber proc
    PUSH bx
    PUSH cx
    PUSH si
    
    XOR ax, ax
    XOR si, si
    
    LEA bx, buffer+2
    
nextDigit:
    MOV bl, [bx+si]
    CMP bl, 13
    JE doneNumber
    CMP bl, 0
    JE doneNumber
    
    SUB bl, 30h
    
    MOV cx, ax
    MOV ax, 10
    MUL cx
    
    XOR bh, bh
    ADD ax, bx
    
    LEA bx, buffer+2
    INC si
    JMP nextDigit
    
doneNumber:
    POP si
    POP cx
    POP bx
    RET
ReadNumber endp

PrintNumber proc
    PUSH ax
    PUSH bx
    PUSH cx
    PUSH dx
    
    MOV cx, 0     
    MOV bx, 10
    
divide:
    XOR dx, dx  
    DIV bx        
    PUSH dx        
    INC cx
    CMP ax, 0
    JNE divide
    
printDigits:
    POP dx
    ADD dl, 30h  
    MOV ah, 02h     
    INT 21h
    LOOP printDigits
    
    POP dx
    POP cx
    POP bx
    POP ax
    RET
PrintNumber endp

end main