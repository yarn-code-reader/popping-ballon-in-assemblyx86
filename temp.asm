[org 0x0100]
jmp start
%include "baldraw.asm"
%include "floatin.asm"
%include "poppin.asm"
%include "loadingFiles.asm"
%include "initialSetup.asm"
%include "timer.asm"
%include "scori.asm"

%include "gameLoop.asm"
ballon_width : dw 21
ballon_height : dw 30
old_key_board_isr : dd 0
font : incbin "myfont.font"
;booleans to see which screen is active
start_screen_active : dw 1
game_screen_active : dw 0
pause_screen_active : dw 0
gameover_screen_active : dw 0

start:
 
;going into graphic mode
  mov ax, 0x13
  int 0x10
  mov ax, cond_sol
  

  mov ax, 0
  mov es, ax
  mov di, 046Ch
  mov ax, [es:di]      ; low word of tick count
  mov dx, [es:di+2]    ; high word of tick count
  mov [initial_tickcount], ax
  mov [initial_tickcount+2], dx

  call initalizeTheGame
  call initialize_position_system
  call gameOverScreen
  call init_seed
  
  call initialize_a_balloon
  call initialize_a_balloon
  call initialize_a_balloon
  call initialize_a_balloon
  mov ax, [di_arr]

  push 0
  pop es

  mov ax, [es:9*4]
  mov [old_key_board_isr], ax
  mov ax, [es:9*4 + 2]
  mov [old_key_board_isr + 2], ax

  cli
	mov word[es:9*4], my_keyboard_isr
	mov word[es:9*4 + 2], cs
	sti

  idk:
  call gameloop


 ;DONT HARDCORE VALUES -> PUT THEM LIKE THIS
  ;  mov ax, cs
  ;  add ax , 0x1000
  ;  push ax
  ;  push cs
  
  ; call float_fun
 
    ; OPTIONAL : wait for keypress before exit3
  before_nifnite_loop:
  jmp idk
    ;unhooking
    mov ax,[old_key_board_isr]
    mov bx, [old_key_board_isr + 2]
    mov [es:9*4], ax
    mov [es:9*4 + 2], bx
    ;going back to text mode
    mov ax, 0x0003
    int 0x10

    mov ax , 0x4c00
    int 21h
