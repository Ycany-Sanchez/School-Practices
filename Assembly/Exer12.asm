; Filename: Exer12.asm
; String printing 
; Name: Ycany Ashra T. Sanchez
; Date: August 24, 2025

.model small
.stack 100h

.data 
    msg1 db 'Ycany Ashra Tuagnon Sanchez$'
    msg2 db 0Dh,0Ah, 'Bachelor of Science in Computer Science 2nd Year$'
    msg3 db 0Dh,0Ah, 'College of Computer Studies$'
    msg4 db 0Dh,0Ah, 'Cebu Institute of Technology - University$'

.code
main proc

    ;clears screen
    mov ax, 0003h
    int 10h

    mov ax, @data
    mov ds, ax

    ;print msg1
    mov ah, 9
    mov dx, offset msg1
    int 21h

    ;print msg2
    mov dx, offset msg2
    int 21h

    ;print msg3
    mov dx, offset msg3
    int 21h

    ;print msg4
    mov dx, offset msg4
    int 21h

    ;end
    mov ah, 4Ch
    int 21h

main endp
end main
