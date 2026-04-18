di_arr :times 32 dw -1
initial_arr :times 8 dw 0
final_arr : times 8 dw 1
ballon_count : dw 8
ballon_count_temp : dw 0
freespace : dw 0

seed : dw 0
arr_of_curr_letters : times 16 dw 'a' 
value_of_cs: dw 0
value_of_ip: dw 0
prev_of_ip: dw cond_sol
value_of_flag: dw 0
; img : incbin "bal.raw"
ballon_popped : dw 0
freespace_arr : dw 1,2,3,4,5,6,7, -1

freeSpace_arr_updation:
  ; [bp + 4] -> index which needs to be deleted
  push bp
  mov bp, sp
  push si
  push ax
  push cx
  push dx
  push bx

  mov bx, [bp + 4]
  shl bx,1


  mov ax, [cs:freespace]
  mov [cs:freespace_arr + bx], ax
  shr bx,1
  mov [cs:freespace],bx

  pop bx
  pop dx
  pop cx
  pop ax
  pop si
  pop bp
  ret 2
draw_ballon:
  ;[bp + 4] -> segment
  ;[bp + 6] -> di
  ;[bp + 8] -> si
  ;[bp + 10] -> inital_point
  ;[bp + 12] -> final_point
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
  
  mov di,[bp + 6]
  mov si,[bp + 8]
  mov ds, [bp + 4]
  mov ax, 0xa000
  mov es,ax
  mov ax, [bp + 10]
  mul word[cs:ballon_width]
  add si, ax

  mov cx,[bp + 12]
  sub cx, [bp + 10]
  
  loadBalloon:
      push cx
      mov cx, [cs:ballon_width] ;width 
      rep movsb
      pop cx
      mov dx, 320
      sub dx, [cs:ballon_width]
      add di, dx
  loop loadBalloon

  end_of_draw_ballon:
  pop ds
  pop es
  pop di
  pop bx
  pop dx
  pop cx
  pop ax
  pop si
  pop bp
  ret 10

restore_ballon:
    ;[bp + 4] -> di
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
    

    mov ax, cs
    add ax , 0x2000 ;points towards 3b70 which contains background pixels , already this segment is defined in load img function 
    mov ds , ax

    push 0xA000
    pop es
    mov di, [bp + 4]
    mov si, di
    mov cx, [cs:ballon_width] ;width , moving amount of pixels into cx -> 64,000 pixels
    rep movsb
 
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

delay:
  push cx
  push ax
  mov  cx , 0xffff
  delay_loop : loop delay_loop
 
  pop ax
  pop cx
  ret

updating_all_the_arrays:
  ; [bp + 4] -> index which needs to be updated
  push bp
  mov bp, sp
  pusha

  mov bx, [bp + 4]
  mov dx ,[di_arr + bx]
  cmp dx, 320
  jb when_ballon_on_first_row
  sub dx, 320
  mov [di_arr + bx], dx
  jmp updating_final_arr

  when_ballon_on_first_row:
  add word[initial_arr + bx], 1
  jmp ending_of_updating_arrays
  
  updating_final_arr:
  mov dx, [final_arr + bx]
  cmp dx, [ballon_height]
  jae ending_of_updating_arrays
  add word[final_arr + bx], 1

  ending_of_updating_arrays:
  popa
  pop bp
  ret 2
init_seed:
    mov ah, 00h
    int 1Ah        ; BIOS time ticks
    mov [seed], dx   ; use DX as seed
    ret

random_fun:
  ; [bp + 4] ->max
  ; [bp + 6] ->min
  push bp 
  mov bp, sp
  push ax
  push cx
  push dx
  push bx

 
   
  mov ax, [seed]
  mov bx, 25173
  mul bx
  add ax, 13849
  adc dx, 0 ;contains the higher 16bits of seed after multiplication
  mov [seed], ax

  ; compute range = max - min + 1
  mov ax, [bp + 4]
  sub ax, [bp + 6]
  inc ax
  mov bx, ax   ; BX = range

  ; random = seed % range
  xor dx, dx
  mov ax, [seed] ; <— Seed used HERE
  div bx
  mov ax, dx   ; random = DX 

  ; random = random + min
  add ax, [bp + 6]
  mov [bp + 6], ax ;return through stack

  pop bx
  pop dx
  pop cx
  pop ax
  pop bp
  ret 2

get_address:
; [bp + 4] -> letter jiska address claculate karna 
  push bp
  mov bp, sp
  push si
  push ax
  push cx
  push dx
  push bx

  ; push 0
  ; push 25
  ; call random_fun
  ; pop ax
  mov bx, 'a'
  mov ax , [bp + 4]
  sub ax, bx
  mov bx, 630
  mul bx
  ; add ax, img ;
  add ax, 0 ;
  mov [bp + 4], ax ;return through stack

  pop bx
  pop dx
  pop cx
  pop ax
  pop si
  pop bp
  ret

res_portion_of_code:
        res_bal_parameters:
        cmp word[di_arr + bx],320
        jae changed_para
        
        normal_para:
        mov ax, [final_arr + bx]
        sub ax,  [initial_arr + bx]
        mov dx , 320
        mul dx
        jmp function_call
      
        changed_para:
        mov ax, 320
        mul word[cs:ballon_height]
      

       function_call:
        mov dx, [di_arr + bx]
        add dx, ax ;is location sa shru karna restore
        ;add dx, 320
        push dx
        call restore_ballon
        ret

float_fun:
    ;[bp + 4] -> segment of ballon
    ;[bp + 6] -> segment of background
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
   
   call init_seed
    mov cx, 228
    starting_of_inf_loop:
    push cx
    mov cx, [ballon_count]
    mov bx , 0
    sol:
        cmp [di_arr + bx], -1 ;check if the ballon is to be drawn or not
        jz cond_sol ;if di = -1 then jump to cond_sol

        mov  dx, [initial_arr + bx] ;compare intial and final of ballons
        cmp dx,[final_arr + bx]
        jb normal_exec ;if intitial is below final then do normalexecution
        
        removing_bal: ;otherwise remove that ballon
        push word[di_arr + bx]
        mov  [di_arr + bx], -1
        call restore_ballon
        push bx 
        call free_balloon_by_index
        dec word[ballon_count_temp]

        jmp cond_sol

        normal_exec:
        push word[final_arr + bx]
        push word[initial_arr + bx]
        push word[arr_of_curr_letters + bx]
        call get_address
        push word[di_arr + bx]
        push word [bp + 4]
        call draw_ballon
 
        mov ax ,[final_arr + bx]
        cmp ax, [ballon_height]
        jnz updating_arrays

        call res_portion_of_code

      ;   res_bal_parameters:
      ;   push word[bp + 6] ;pushing the segment
      ;   cmp word[di_arr + bx],320
      ;   jae changed_para
        
      ;   normal_para:
      ;   mov ax, [final_arr + bx]
      ;   sub ax,  [initial_arr + bx]
      ;   mov dx , 320
      ;   mul dx
      ;   jmp function_call
      
      ;   changed_para:
      ;   mov ax, 320
      ;   mul word[cs:ballon_height]
      

      ;  function_call:
      ;   mov dx, [di_arr + bx]
      ;   add dx, ax ;is location sa shru karna restore
      ;   ;add dx, 320
      ;   push dx
      ;   call restore_ballon

        ;updating all the arrays
       
        updating_arrays:
        push bx
        call updating_all_the_arrays
      ;   mov dx ,[di_arr + bx]
      ;   cmp dx, 320
      ;   jb when_ballon_on_first_row
      ;   sub dx, 320
      ;   mov [di_arr + bx], dx
      ;   jmp updating_final_arr

      ;   when_ballon_on_first_row:
      ;   add word[initial_arr + bx], 1
      ;   jmp cond_sol
       
      ;   updating_final_arr:
      ;   mov dx, [final_arr + bx]
      ;   cmp dx, [ballon_height]
      ;   jae cond_sol
      ;   add word[final_arr + bx], 1
        
        cond_sol: 
        add bx , 2
       
        loop sol
        ;  mov ax, [ballon_count_temp]
        ; cmp [ballon_count], ax
        ;   je solLabel

        ; mov [ballon_count], ax
        ; solLabel:

        pop cx
        call delay
        call delay
        
        ;jmp  starting_of_inf_loop

    pop ds
    pop es
    pop di
    pop bx
    pop dx
    pop cx
    pop ax
    pop si
    pop bp

   ret 4



