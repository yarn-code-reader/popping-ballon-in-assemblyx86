; ab basically ksrna ya ha ka 
; jo game screen active hogi 
; uskr hisab sa functions call hoge
game_screen_drawn: dw 0
spawn_timer: dw 0
spawn_delay: dw 18        ; 18 timer ticks ≈ 1 second 
initial_tick_Count: dw 0



gameloop:
;  cmp word [cs:start_screen_active], 1
;  je startScreen
 cmp word [cs:start_screen_active], 1
 je startScreen
 cmp word [cs:game_screen_active], 1
 je gameScreen
 cmp word [cs:gameover_screen_active], 1
 je gameOverLoop
 ret
 ;jnz before_inifnite_loop

gameOverLoop:
 ret


gameScreen:
 cmp word [cs:game_screen_drawn], 1
 je gameScreen_loop
 
 ; Draw game screen
 mov ax, cs
 add ax, 0x2000
 push ax
 call executeBackground
 
 ; Load game screen palette (offset 786 in palette segment)
 mov ax, [BalloonFileSize]
 add ax, 768
 push ax  ; Offset in the palette segment
 mov ax, cs
 add ax, 0x5000
 push ax
 call executePallete
 
 mov word [cs:game_screen_drawn], 1
 
gameScreen_loop:
 ; Add your game logic here (balloon spawning, movement, etc.)
cmp word [cs:game_screen_active], 1
jne skipgame
    mov ax, cs
   add ax , 0x2000
   push ax
    mov ax, cs
   add ax , 0x5000
   push ax

 call float_fun
 call update_spawn_timer
 call displayTime
 call restore_timer_background
 call displayScore
 ;call restore_score_background
 push es
 mov ax, 0
 mov es,ax
 mov di, 0x046C
 mov bx, [es:di+2]
 pop es
 sub bx, word[initial_tick_Count]
 cmp bx, 360
 jl skipgame
 mov word [cs:game_screen_active], 0
 mov word [cs:game_screen_drawn], 0
mov [cs:gameover_screen_active], 1
call gameOverScreen
 ; call spawnBalloons
 ; call moveBalloons
 ; call checkCollisions
 
;  Small delay to prevent CPU hogging
;  mov cx, 0x0001
;  mov dx, 0x0000
;  mov ah, 0x86
;  int 0x15
 skipgame:
 cmp word [cs:game_screen_active], 1
 je gameScreen_loop
ret


 pauseScreen:
    push bp
    mov bp, sp
    push si
    push ax
    push cx
    push dx
    push bx
    push di
    push es
    push ds
  
    ;  cmp word [cs:start_screen_drawn], 1
    ;  je startScreen_loop
    
    ; Draw start screen
    mov ax, cs
    add ax, 0x3000
    push ax
    call executeBackground
    
    ; Load start screen palette (offset 0 in palette segment)
    mov ax, [BalloonFileSize]
    add ax, 768
    add ax, 768
    push ax  ; Offset in the palette segment
    mov ax, cs
    add ax, 0x5000
    push ax
    call executePallete
    
    ; mov word [cs:start_screen_drawn], 1
    ; mov word [cs:game_screen_drawn], 0  ; Reset game screen flag
    
    ; startScreen_loop:
    ; cmp word [cs:start_screen_active], 1
    ; je startScreen_loop
    ; jmp gameloop
    
    pop ds
    pop es
    pop di
    pop bx
    pop dx
    pop cx
    pop ax
    pop si
    pop bp
    ret 


 startScreen:
    push bp
    mov bp, sp
    push si
    push ax
    push cx
    push dx
    push bx
    push di
    push es
    push ds
  
    ;  cmp word [cs:start_screen_drawn], 1
    ;  je startScreen_loop
    
    ; Draw start screen
    mov ax, cs
    add ax, 0x1000
    push ax
    call executeBackground
    
    ; Load start screen palette (offset 0 in palette segment)
    push [BalloonFileSize]  ; Offset in the palette segment
    mov ax, cs
    add ax, 0x5000
    push ax
    call executePallete
    
    ; mov word [cs:start_screen_drawn], 1
    ; mov word [cs:game_screen_drawn], 0  ; Reset game screen flag
    
    ; startScreen_loop:
    ; cmp word [cs:start_screen_active], 1
    ; je startScreen_loop
    ; jmp gameloop
    
    pop ds
    pop es
    pop di
    pop bx
    pop dx
    pop cx
    pop ax
    pop si
    pop bp
    ret 


 gameOverScreen:
    push bp
    mov bp, sp
    push si
    push ax
    push cx
    push dx
    push bx
    push di
    push es
    push ds
  
    ;  cmp word [cs:start_screen_drawn], 1
    ;  je startScreen_loop
    
    ; Draw start screen
    mov ax, cs
    add ax, 0x4000
    push ax
    call executeBackground
    
    ; Load start screen palette (offset 0 in palette segment)
    mov ax, [BalloonFileSize]
    add ax, 768
    add ax, 768
    add ax, 768
    push ax
    mov ax, cs
    add ax, 0x5000
    
    push ax
    call executePallete
    
    ; mov word [cs:start_screen_drawn], 1
    ; mov word [cs:game_screen_drawn], 0  ; Reset game screen flag
    
    ; startScreen_loop:
    ; cmp word [cs:start_screen_active], 1
    ; je startScreen_loop
    ; jmp gameloop
    
    pop ds
    pop es
    pop di
    pop bx
    pop dx
    pop cx
    pop ax
    pop si
    pop bp
    ret 


update_spawn_timer:
    push ax
    push bx
    
    inc word [spawn_timer]
    mov ax, [spawn_timer]
    cmp ax, [spawn_delay]
    jl not_yet
    

    mov ax, [ballon_count_temp]
    cmp ax, [ballon_count]
    je another_label
    jg not_yet

    mov word [spawn_timer], 0
    call initialize_a_balloon
    jmp not_yet

    another_label:
    ; ballon_count_temp == ballon_count, nothing to do
    mov ax, [ballon_count_temp]
    mov ax, [ballon_count]

    
not_yet:
    pop bx
    pop ax
    ret