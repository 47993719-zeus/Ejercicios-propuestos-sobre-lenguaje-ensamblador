
;   BUCLE WHILE-DO
;   n = 5
;   fant = 1
;   f = 1
;   i = 2
;   while (i <= n) {
;        faux = f
;        f = f + fant
;        fant = faux
;        i = i + 1
;   }


.model small
.stack 100h

.data
    n     db 5    
    fant  db 1
    f     db 1 
    i     db 2
    faux  db ?

.code
main proc
    mov ax, @data
    mov ds, ax

WHILE_LOOP:

    ; cargar i y n
    mov al, i
    mov bl, n
    cmp al, bl
    jg END_WHILE      ; mientras i <= n  seguimos

    ; faux = f
    mov al, f
    mov faux, al

    ; f = f + fant
    mov al, f
    add al, fant
    mov f, al

    ; fant = faux
    mov al, faux
    mov fant, al

    ; i = i + 1
    inc i

    jmp WHILE_LOOP

END_WHILE:

    mov ah, 4Ch
    int 21h

main endp
end main
