
; PROGRAMA:
; a = 13
; b = 16
; while(a > 10){
;     a = a - 1;
;     b = b + 2;
; }
; if(a < b) swap(a,b)
; else     b = a - 1;


.model small
.stack 100h

.data
    a   db 13     ; variable a
    b   db 16     ; variable b
    temp db ?     ; variable auxiliar para swap

.code
main proc
    mov ax, @data
    mov ds, ax

;BUCLE WHILE (a > 10)
WHILE_LOOP:
    mov al, a
    cmp al, 10
    jle END_WHILE         ; si a <= 10  salir del while

    ; a = a - 1
    dec al
    mov a, al

    ; b = b + 2
    mov bl, b
    add bl, 2
    mov b, bl

    jmp WHILE_LOOP

END_WHILE:

;IF (a < b)
    mov al, a
    mov bl, b
    cmp al, bl
    jge ELSE_PART       ; si a >= b  ir a else

;THEN  swap(a,b)
THEN_PART:
    mov temp, al   ; temp = a
    mov al, b      ; al = b
    mov a, al      ; a = b
    mov al, temp   ; al = temp
    mov b, al      ; b = a original
    jmp END_IF

;ELSE  b = a - 1
ELSE_PART:
    mov al, a
    dec al
    mov b, al

END_IF:

;Fin del programa
    mov ah, 4Ch
    int 21h

main endp
end main
