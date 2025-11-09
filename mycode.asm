
; IF ( x >= y )  THEN
;       x = x + 2
;       y = y + 2
; ELSE
;       x = x - 2
;       y = y - 2

.model small

.stack 100h

.data
    x db 10      
    y db 7     

.code
main proc
    mov ax, @data
    mov ds, ax

    ;cargar variables a registros
    mov al, x
    mov bl, y

    ;comparacion
    cmp al, bl         ; AL - BL
    jl  ELSE_PART      ; si AL < BL --> saltar al ELSE

    ;IF PART: x >= y
    add al, 2
    add bl, 2
    jmp END_IF

    ;ELSE PART: x < y
ELSE_PART:
    sub al, 2
    sub bl, 2

    ;almacenar resultados
END_IF:
    mov x, al
    mov y, bl

    ;terminar programa 
    mov ah, 4Ch
    int 21h

main endp
end main
