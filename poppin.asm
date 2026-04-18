my_keyboard_isr:
; cmp [cs:game_screen_active], 1
; jne normal_execution
pushf
call far[cs:old_key_board_isr]

; pop ax
; mov word[cs:value_of_cs], ax
; pop ax
; mov word[cs:value_of_flag], ax
; pop ax
; mov word[cs:prev_of_ip], ax
normal_execution:
push si
push ax
push cx
push dx
push di
push bx
push ax
push es

mov ah, 0x01
int 16h

mov bh, ah
shl bh, 1
jc en


check_for_start_screen:
cmp [cs:start_screen_active], 1
jne check_for_game_screen
    s_key_in_start_screen:
    cmp ah , 0x1F
    jne o_key_in_start_screen
    mov [cs:start_screen_active], 0
    mov [cs:game_screen_active], 1
    mov [cs:game_screen_drawn], 0
    mov ax, 0
    mov es,ax
    mov di, 0x046C
    mov bx, [es:di+2]
    mov [cs:initial_tick_Count], bx
    jmp out_of_comparisons
   
    o_key_in_start_screen:
    jmp out_of_comparisons

check_for_game_screen:
cmp [cs:game_screen_active], 1
jne check_for_pause_screen
    p_key_in_game_screen:
    cmp ah , 0x39
    jne out_of_comparisons
    mov [cs:pause_screen_active], 1
    mov [cs:game_screen_active], 0
    mov [cs:game_screen_drawn], 0
    call pauseScreen
    jmp out_of_comparisons

check_for_pause_screen:
cmp [cs:pause_screen_active], 1
jne check_for_game_over_screen
    p_key_in_pause_screen:
    cmp ah , 0x39
    jne out_of_comparisons
    mov [cs:pause_screen_active], 0
    mov [cs:game_screen_active], 1
    mov [cs:game_screen_drawn], 0
    jmp out_of_comparisons

check_for_game_over_screen:
cmp [cs:pause_screen_active], 1
jne out_of_comparisons
    r_key:
    cmp ah , 0x39
    jne out_of_comparisons
    mov [cs:gameover_screen_active], 0
    mov [cs:start_screen_active], 1
    mov [cs:game_screen_drawn], 0

    call initalizeTheGame
    call initialize_position_system
    call startScreen
    call init_seed

    call initialize_a_balloon
    call initialize_a_balloon
    jmp out_of_comparisons




out_of_comparisons:

mov cx, [cs:ballon_count]
mov bx, 0

checkin:
cmp word [cs:di_arr + bx], -1      ; ← ADD THIS CHECK!
je end_of_loop                      ; Skip if balloon already inactive

cmp al,  [cs:arr_of_curr_letters + bx]
jnz  end_of_loop

push bx
call remove_a_ballon

mov word[cs:di_arr+bx], -1
mov word[cs:arr_of_curr_letters + bx], 0
push bx 
call free_balloon_by_index

; push bx 
; call freeSpace_arr_updation

dec word[cs:ballon_count_temp]

mov word[cs:ballon_popped], 1
    mov ax, cs
   add ax , 0x2000
   push ax
    mov ax, cs
   add ax , 0x5000
   push ax

 call float_fun
 add word[cs:score], 5
 call restore_score_background
jmp en

end_of_loop:
add bx ,2
loop checkin
jmp after2

en:
after2:
mov ax,0C00h ;equivalent of "mov ah,0Ch mov al,0" ;THIS CLEARS THE KEYBAORD BUFFER
int 21h



   pop es
pop ax
pop bx
pop di
pop dx
pop cx
pop ax
pop si

; push word [cs:value_of_flag] ; flags of new task
; push word [cs:value_of_cs] ; flags of new task

; cmp word[cs:ballon_popped], 1
; je changedip
iret
changedip:
; mov word[cs:ballon_popped], 0
; pop [cs:value_of_ip]
; pop [cs:value_of_ip]
; pop [cs:value_of_ip]
; sti
; int3
; jmp cond_sol



remove_a_ballon:
    ;[bp + 4] -> index to be removed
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

    mov bx , [bp + 4]
    mov cx, [cs:ballon_height]
    inc cx
    mov dx, [cs:di_arr + bx]
    restorin:
    push dx
    call restore_ballon
    mov ax, 320
    add dx, ax

    loop restorin
    pop ds
    pop es
    pop di
    pop bx
    pop dx
    pop cx
    pop ax
    pop si
    pop bp
    ret 2


