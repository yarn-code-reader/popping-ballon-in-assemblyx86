; In your data segment:
;score dw 0              ; numeric score value (don't modify this)
scoreStr times 6 db 0   ; ASCII string buffer for display

displayScore:
    pusha
    push es
    
    mov ax, [score]     ; Read numeric score value
    call printDigitS    ; Convert to string and display
   
    
    pop es
    popa
    ret

printDigitS:
    pusha
    
    mov bx, 10
    mov cx, 0
    cmp ax, 0
    jne convertLoopS
    push 0
    inc cx
    jmp displayDigitsS
    
convertLoopS:
    xor dx, dx
    div bx
    push dx
    inc cx
    test ax, ax
    jnz convertLoopS
    
displayDigitsS:
    mov di, 0
displayLoopS:
    pop dx
    add dl, '0'
    mov [scoreStr + di], dl  ; Write to scoreStr buffer
    inc di
    loop displayLoopS
    
    mov byte [scoreStr + di], 0  ; Null terminator
    
    ; setting graphics segment
    mov ax, 0xA000
    mov es, ax
    
    ; displaying score on screen
    mov ax, 229
    push ax
    mov ax, scoreStr        ; Pass address of string buffer
    push ax
    mov ax, 340
    push ax
    mov ax, 10
    push ax
    call printing_a_string
    
    popa
    ret

restore_score_background:
    pusha
    push ds
    push es
    
    mov ax, 0xA000
    mov es, ax
    mov ax, cs
    add ax, 0x2000
    mov ds, ax
    
    mov ax, 340
    push ax
    mov ax, 10
    push ax
    call calculatePosition2
    pop di
    
    mov si, di
    mov cx, 10
    
restoreLoopS:
    push cx
    mov cx, 30
    cld
    rep movsb
    pop cx
    add di, 290
    add si, 290
    loop restoreLoopS
    
    pop es
    pop ds
    popa
    ret