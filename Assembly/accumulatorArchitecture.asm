; Filename: accumulatorArchitecture.asm
; Accumulator Register Program multiplication program
; Name: Ycany Ashra T. Sanchez
; Date: 11/28/2025

.model small
.stack 100h

.data
    prod dw ?
    i dw ?
    n dw ?
    buffer db 6 dup(?)
    msg1 db 'Enter initial prod: $'
    msg2 db 13,10,'Enter starting i: $'
    msg3 db 13,10,'Enter n: $'
    msg4 db 13,10,'$'
    msg5 db 13,10,'Final product: $'

.code
main proc
    MOV ax,@data
    MOV ds,ax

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

    LEA dx,msg1
    MOV ah,09h
    INT 21h
    CALL readnumber
    MOV prod,ax

    LEA dx,msg2
    MOV ah,09h
    INT 21h
    CALL readnumber
    MOV i,ax

    LEA dx,msg3
    MOV ah,09h
    INT 21h
    CALL readnumber
    MOV n,ax


    MOV ax,i
    CMP ax,n
    JLE continue
    
    ; Swap i and n
    MOV bx,n
    MOV n,ax
    MOV i,bx
    
continue:
while:
    MOV ax,i
    CMP ax,n
    JG endwhile
    MOV ax,prod
    MUL i
    MOV prod,ax
    MOV ax,i
    ADD ax,1
    MOV i,ax
    JMP while
endwhile:

    LEA dx,msg5
    MOV ah,09h
    INT 21h
    MOV ax,prod
    CALL printnumber

    LEA dx,msg4
    MOV ah,09h
    INT 21h

    MOV ah,4ch
    INT 21h
main endp

readnumber proc
    PUSH bx
    PUSH cx
    PUSH dx
    
    XOR bx,bx
    XOR cx,cx
    
readloop:
    MOV ah,01h
    INT 21h
    
    CMP al,13
    JE readdone
    
    CMP al,'0'
    JL readloop
    CMP al,'9'
    JG readloop
    
    SUB al,'0'
    MOV cl,al
    MOV ax,bx
    MOV dx,10
    MUL dx
    ADD ax,cx
    MOV bx,ax
    JMP readloop
    
readdone:
    MOV ax,bx
    POP dx
    POP cx
    POP bx
    RET
readnumber endp

printnumber proc
    PUSH ax
    PUSH bx
    PUSH cx
    PUSH dx
    
    XOR cx,cx
    MOV bx,10
    
divideloop:
    XOR dx,dx
    DIV bx
    PUSH dx
    INC cx
    TEST ax,ax
    JNZ divideloop
    
printloop:
    POP dx
    ADD dl,'0'
    MOV ah,02h
    INT 21h
    LOOP printloop
    
    POP dx
    POP cx
    POP bx
    POP ax
    RET
printnumber endp

end main