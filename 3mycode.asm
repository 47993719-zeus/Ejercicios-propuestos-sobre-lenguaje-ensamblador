
; PROGRAMA: MCD por algoritmo de Euclides (restas)
; a = 5
; b = 15
; while(a != b){
;     if(a > b) a = a - b;
;     else      b = b - a;
; }
; mcd = a   ; (cuando salen del while, a=b)


.model small
.stack 100h

.data
    a   db 5     ; primer numero
    b   db 15    ; segundo numero
    mcd db ?     ; resultado final

.code
main proc
    mov ax,@data
    mov ds,ax

WHILE_LOOP:

    ; cargar variables en registros
    mov al, a
    mov bl, b
    cmp al, bl
    je END_WHILE        ; si a == b  salir del while

    ; IF (a > b)
    ja A_MAYOR          ; ja = jump above   (AL > BL SIN SIGNO)

; ELSE ? (b > a)
B_MAYOR:
    mov bl, b
    sub bl, a           ; b = b - a
    mov b, bl
    jmp WHILE_LOOP

; IF verdadero (a > b)
A_MAYOR:
    mov al, a
    sub al, b           ; a = a - b
    mov a, al
    jmp WHILE_LOOP

END_WHILE:

    mov al, a        ; cuando terminan ? a == b
    mov mcd, al
                     
   
    mov ah, 4Ch
    int 21h
    
main endp
end main



