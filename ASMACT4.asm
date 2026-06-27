.MODEL SMALL
.STACK 100h

.DATA
    buffer db 100 dup('$')     
    msg1   db "INPUT:$"
    msg2   db "GAY LINGO:$" 

.CODE
MAIN PROC
    mov ax, @data
    mov ds, ax

    mov ax, 0003h
    int 10h

    mov ax, 1003h
    mov bl, 00h
    int 10h

    mov ax, 0600h
    mov bh, 10h
    mov cx, 0205h
    mov dx, 084Bh
    int 10h

    mov ax, 0600h
    mov bh, 0E0h
    mov cx, 0307h      
    mov dx, 0749h      
    int 10h

    mov ax, 0600h
    mov bh, 10h
    mov cx, 0C05h      
    mov dx, 124Bh      
    int 10h

    mov ax, 0600h
    mov bh, 0E0h
    mov cx, 0D07h      
    mov dx, 1149h      
    int 10h

    mov ah, 02h
    mov bh, 00h
    mov dh, 05h
    mov dl, 09h
    int 10h

    mov ah, 09h
    lea dx, msg1
    int 21h

    mov si, 0

input_loop:
    mov ah, 1
    int 21h

    cmp al, 13
    je end_input

    mov buffer[si], al
    inc si
    jmp input_loop

end_input:
    mov buffer[si], '$'

    mov ah, 02h
    mov bh, 00h
    mov dh, 0Fh
    mov dl, 09h
    int 10h

    mov ah, 09h
    lea dx, msg2
    int 21h

    dec si             
    mov bx, 0

reverse_loop:
    cmp si, -1
    je end_program

    mov al, buffer[bx+si]
    
    mov ah, 2
    mov dl, al
    int 21h

    dec si
    jmp reverse_loop

end_program:
    mov ah, 02h
    mov dh, 22
    mov dl, 0
    int 10h

    mov ah, 4Ch
    int 21h

MAIN ENDP
END MAIN