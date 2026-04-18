initial_tickcount: dd 0
time dw 0,0,0,0,0,0,0,0,0,0

timer_x dw 300 ; X position on screen
timer_y dw 10 ; Y position on screen
digit_width equ 8 ; width of each digit in pixels
digit_height equ 8 ; height of digits in pixels
max_digits equ 5 ; max digits to display
timer_buffer times digit_width*digit_height*max_digits db 0 ; buffer for background

sleep:
	push cx
	mov cx, 0xffff
	delay1:
		loop delay1
	pop cx
	ret

strlen: ;return the value through stack
  push bp
  mov bp,sp
 ;[bp + 4] -> string
 ;pushing all registers used
  push ax
  push bx
  push cx
  push dx
  push si
  push di
  push es

 ;pointing es towards ds
  push ds
  pop es
  mov di, [bp + 4] ;move string address to di
  mov ax, 0

  mov cx, 0xffff
  repne scasb
  mov ax, 0xffff
  sub ax, cx
  dec ax
  mov [bp + 4],ax

 ;popping all registers used
  pop es
  pop di
  pop si
  pop dx
  pop cx
  pop bx
  pop ax
  pop bp

  ret 
; calculatePosition2:
; push bp
; mov bp, sp
; push ax
; push bx
; push dx
 
; mov ax, 320
; mov bx, [bp+4] ;y
; mul bx
; add ax, [bp+6] ;x
 
; mov [bp + 6], ax ; basically return through stack
 
; pop dx
; pop bx
; pop ax
; pop bp
; ret 2

; cal_bit_mask:
; push bp
; mov bp,sp
; ;[bp + 4] -> char
; ;pushing all registers used
; push ax
; push bx
; push cx
; push dx
; push si
; push di
; push es

; mov ax, [bp + 4]
; mov ah, 0x00
; mov bx , 8
; mul bl
; add ax, font
; mov [bp + 4], ax
; ;popping all registers used
; pop es
; pop di
; pop si
; pop dx
; pop cx
; pop bx
; pop ax
; pop bp

; ret 
; printing_a_string: ;assuming ka its in graphics mode already
; push bp
; mov bp,sp
; ;pushing all registers used
; push ax
; push bx
; push cx
; push dx
; push si
; push di

; mov ax, [bp + 8]
; push ax
; call strlen
; pop cx ;cx has string length

; mov ax , [bp + 6]
; push ax
; mov ax , [bp + 4]
; push ax
; call calculatePosition2
; pop di ;di has location of where to print

; mov bx, [bp + 8] ; bx has string offset

; main_printing:
; mov ax,[bx] ; moving first character into ax
; push ax
; call cal_bit_mask
; pop si ; now si has address of bit mask
; ; mov si, 0x02FA

; mov ax, [bp + 10] ; pushing color attribute
; push ax
; push si
; push di

; call char_printing
; add bx, 1 ; moving to next character
; add di, 10 ; moving to next location
; loop main_printing

; ;popping all registers used
; pop di
; pop si
; pop dx
; pop cx
; pop bx
; pop ax
; pop bp
; ret 8

; char_printing:
; push bp
; mov bp,sp
; ;pushing all registers used
; push ax
; push bx
; push cx
; push dx
; push si
; push di
 
; mov di, [bp + 4]
; mov si, [bp + 6]
; mov cx , 8
; eightTimes:
; xor dx,dx ; mov dx = 0
; mov dx, [si] ; move the first byte in dx
; mov dh, 0x00

; push cx ; cx ki value ko stack pa dal rahe
; mov cx , 8 ; inner loop ka count
; ; now to print that byte on screen
; lsloop:
; shl dl,1
; jnc lsloop_cond

; ;printing the pixel
; push dx ; saving value of dx
; xor dx,dx ;dx = 0
; mov dx, [bp + 8] ; moving color attribute into dx
; mov [es:di], dl ; placing pixel
; pop dx ; dx mai orignal valye wapis


; lsloop_cond:
 
; add di, 1
; ;mov [es:di], 3
 
; loop lsloop

; pop cx
; add di, 312 ; moving di to next row
; add si,1
; loop eightTimes

; ;popping all registers used
; pop di
; pop si
; pop dx
; pop cx
; pop bx
; pop ax
; pop bp
; ret 6


; ; maine change kiya
; bresenhamCircle:
; push bp
; mov bp, sp
; push ax
; push bx
; push cx
; push dx
; push si
; push di

; mov ax, 0 ;x = r
; mov bx, [bp+4] ;y = r
; mov dx, 3
; mov cx, bx
; shl cx, 1
; sub dx, cx ;p = 3-2r

; mov cx, [bp+8] ;xc
; push cx
; mov cx, [bp+6] ;yc
; push cx
; mov cx, ax ;x = r
; push cx
; mov cx, bx ;y = r
; push cx
; call drawCirclePoints
; mov si, ax
; mov di, bx
 
; l1:
; mov si, ax
; add ax, 1
; cmp dx, 0
; jl value1
; jge value2
; value1:
; add dx, 6
; mov cx, ax
; shl cx, 2
; add dx, cx
; jmp cond
; value2:
; sub bx, 1
; add dx, 10
; mov cx, ax
; sub cx, bx
; shl cx, 2
; add dx, cx
; cond:
; mov cx, [bp+8] ;xc
; push cx
; mov cx, [bp+6] ;yc
; push cx
; mov cx, ax ;x = r
; push cx
; mov cx, bx ;y = r
; push cx
; call drawCirclePoints
; cmp ax, bx
; jle l1

; ending:
; pop di
; pop si
; pop dx
; pop cx
; pop bx
; pop ax
; pop bp
; ret 6

; drawCirclePoints:
; ;bp+4, y = ax
; ;bp+6, x = bx
; ;bp+8, yc = cx
; ;bp+10, xc = dx

; push bp
; mov bp, sp
; push ax
; push bx
; push cx
; push dx
; push si
; push di
; mov ax, [bp+4] ;y
; mov bx, [bp+6] ;x
; mov cx, [bp+8] ;yc
; mov dx, [bp+10] ;xc
; mov si, dx
; mov di, cx
; push si
; push di
; call drawLetter ;center
 
; mov si, 0
; mov si, dx
; add si, bx ;xc+x
; mov di, 0
; add di, ax
; add di, cx ;yc+y
; push si
; push di
; call calculatePosition ;1

; mov si, 0
; add si, dx
; sub si, bx ;xc-x
; mov di, 0
; add di, ax
; add di, cx ;yc+y
; push si
; push di
; call calculatePosition ;2
 
; mov si, 0
; add si, dx
; add si, bx ;xc+x
; mov di, 0
; add di, cx
; sub di, ax ;yc-y
; push si
; push di
; call calculatePosition ;3
 
; mov si, 0
; add si, dx
; sub si, bx ;xc-x
; mov di, 0
; add di, cx
; sub di, ax ;yc-y
; push si
; push di
; call calculatePosition ;4
 
; mov si, 0
; add si, dx
; add si, ax ;xc+y
; mov di, 0
; add di, cx
; add di, bx ;yc+y
; push si
; push di
; call calculatePosition ;5
 
; mov si, 0
; add si, dx
; sub si, ax ;xc-y
; mov di, 0
; add di, cx
; add di, bx ;yc+y
; push si
; push di
; call calculatePosition ;6
 
; mov si, 0
; add si, dx
; add si, ax ;xc+y
; mov di, 0
; add di, cx
; sub di, bx ;yc-y
; push si
; push di
; call calculatePosition ;7
 
; mov si, 0
; add si, dx
; sub si, ax ;xc-y
; mov di, 0
; add di, cx
; sub di, bx ;yc-y
; push si
; push di
; call calculatePosition ;8

; pop di
; pop si
; pop dx
; pop cx
; pop bx
; pop ax
; pop bp
; ret 8

; calculatePosition:
; push bp
; mov bp, sp
; push ax
; push bx
; push dx
 
; mov ax, 320
; mov bx, [bp+4] ;yc
; mul bx
; add ax, [bp+6] ;xc
; mov di, ax
; call drawPixel
 
; pop dx
; pop bx
; pop ax
; pop bp
; ret 4

; drawPixel:
; push bp
; mov bp, sp
; push ax
; push dx

; mov dx, 0
; mov dl, 255
; mov [es:di], dl
 
; pop dx
; pop ax
; pop bp
; ret

; ;popping all registers used
; pop es
; pop di
; pop si
; pop dx
; pop cx
; pop bx
; pop ax
; pop bp

; ret 
calculatePosition2:
  push bp
  mov bp, sp
  push ax
  push bx
  push dx
 
  mov ax, 320
  mov bx, [bp+4] ;y
  mul bx
  add ax, [bp+6] ;x
 
  mov [bp + 6], ax ; basically return through stack
 
  pop dx
  pop bx
  pop ax
  pop bp
  ret 2

cal_bit_mask:
  push bp
  mov bp,sp
 ;[bp + 4] -> char
 ;pushing all registers used
  push ax
  push bx
  push cx
  push dx
  push si
  push di
  push es

  mov ax, [bp + 4]
  mov ah, 0x00
  mov bx , 8
  mul bl
  add  ax, font
  mov [bp + 4], ax
 ;popping all registers used
  pop es
  pop di
  pop si
  pop dx
  pop cx
  pop bx
  pop ax
  pop bp

  ret 
printing_a_string: ;assuming ka its in graphics mode already
  push bp
  mov bp,sp
 ;pushing all registers used
  push ax
  push bx
  push cx
  push dx
  push si
  push di
 push ds
 push cs
 pop ds

  mov ax, [bp + 8]
  push ax
 call strlen
  pop cx ;cx has string length

  mov ax , [bp + 6]
  push ax
  mov ax , [bp + 4]
  push ax
 call calculatePosition2
  pop di ;di has location of where to print

  mov bx, [bp + 8] ; bx has string offset

 main_printing:
  mov ax,[bx] ; moving first character into ax
  push ax
 call cal_bit_mask
  pop si ; now si has address of bit mask
 ; mov si, 0x02FA

  mov ax, [bp + 10] ; pushing color attribute
  push ax
  push si
  push di

 call char_printing
  add bx, 1 ; moving to next character
  add di, 10 ; moving to next location
 loop main_printing

 ;popping all registers used
 pop ds
  pop di
  pop si
  pop dx
  pop cx
  pop bx
  pop ax
  pop bp
  ret 8

char_printing:
  push bp
  mov bp,sp
 ;pushing all registers used
  push ax
  push bx
  push cx
  push dx
  push si
  push di
 
  mov di, [bp + 4]
  mov si, [bp + 6]
  mov cx , 8
 eightTimes:
  xor dx,dx ; mov dx = 0
  mov dx, [si] ; move the first byte in dx
  mov dh, 0x00

  push cx ; cx ki value ko stack pa dal rahe
  mov cx , 8 ; inner loop ka count
 ; now to print that byte on screen
 lsloop:
  shl dl,1
  jnc lsloop_cond

 ;printing the pixel
  push dx ; saving value of dx
  xor dx,dx ;dx = 0
  mov dx, [bp + 8] ; moving color attribute into dx
  mov [es:di], dl ; placing pixel
  pop dx ; dx mai orignal valye wapis


 lsloop_cond:
 
  add di, 1
 ;mov [es:di], 3
 
 loop lsloop

  pop cx
  add di, 312 ; moving di to next row
  add si,1
 loop eightTimes

 ;popping all registers used
  pop di
  pop si
  pop dx
  pop cx
  pop bx
  pop ax
  pop bp
  ret 6


; ; maine change kiya
; bresenhamCircle:
; push bp
; mov bp, sp
; push ax
; push bx
; push cx
; push dx
; push si
; push di

; mov ax, 0 ;x = r
; mov bx, [bp+4] ;y = r
; mov dx, 3
; mov cx, bx
; shl cx, 1
; sub dx, cx ;p = 3-2r

; mov cx, [bp+8] ;xc
; push cx
; mov cx, [bp+6] ;yc
; push cx
; mov cx, ax ;x = r
; push cx
; mov cx, bx ;y = r
; push cx
; call drawCirclePoints
; mov si, ax
; mov di, bx
 
; l1:
; mov si, ax
; add ax, 1
; cmp dx, 0
; jl value1
; jge value2
; value1:
; add dx, 6
; mov cx, ax
; shl cx, 2
; add dx, cx
; jmp cond
; value2:
; sub bx, 1
; add dx, 10
; mov cx, ax
; sub cx, bx
; shl cx, 2
; add dx, cx
; cond:
; mov cx, [bp+8] ;xc
; push cx
; mov cx, [bp+6] ;yc
; push cx
; mov cx, ax ;x = r
; push cx
; mov cx, bx ;y = r
; push cx
; call drawCirclePoints
; cmp ax, bx
; jle l1

; ending:
; pop di
; pop si
; pop dx
; pop cx
; pop bx
; pop ax
; pop bp
; ret 6

; drawCirclePoints:
; ;bp+4, y = ax
; ;bp+6, x = bx
; ;bp+8, yc = cx
; ;bp+10, xc = dx

; push bp
; mov bp, sp
; push ax
; push bx
; push cx
; push dx
; push si
; push di
; mov ax, [bp+4] ;y
; mov bx, [bp+6] ;x
; mov cx, [bp+8] ;yc
; mov dx, [bp+10] ;xc
; mov si, dx
; mov di, cx
; push si
; push di
; call drawLetter ;center
 
; mov si, 0
; mov si, dx
; add si, bx ;xc+x
; mov di, 0
; add di, ax
; add di, cx ;yc+y
; push si
; push di
; call calculatePosition ;1

; mov si, 0
; add si, dx
; sub si, bx ;xc-x
; mov di, 0
; add di, ax
; add di, cx ;yc+y
; push si
; push di
; call calculatePosition ;2
 
; mov si, 0
; add si, dx
; add si, bx ;xc+x
; mov di, 0
; add di, cx
; sub di, ax ;yc-y
; push si
; push di
; call calculatePosition ;3
 
; mov si, 0
; add si, dx
; sub si, bx ;xc-x
; mov di, 0
; add di, cx
; sub di, ax ;yc-y
; push si
; push di
; call calculatePosition ;4
 
; mov si, 0
; add si, dx
; add si, ax ;xc+y
; mov di, 0
; add di, cx
; add di, bx ;yc+y
; push si
; push di
; call calculatePosition ;5
 
; mov si, 0
; add si, dx
; sub si, ax ;xc-y
; mov di, 0
; add di, cx
; add di, bx ;yc+y
; push si
; push di
; call calculatePosition ;6
 
; mov si, 0
; add si, dx
; add si, ax ;xc+y
; mov di, 0
; add di, cx
; sub di, bx ;yc-y
; push si
; push di
; call calculatePosition ;7
 
; mov si, 0
; add si, dx
; sub si, ax ;xc-y
; mov di, 0
; add di, cx
; sub di, bx ;yc-y
; push si
; push di
; call calculatePosition ;8

; pop di
; pop si
; pop dx
; pop cx
; pop bx
; pop ax
; pop bp
; ret 8

; calculatePosition:
; push bp
; mov bp, sp
; push ax
; push bx
; push dx
 
; mov ax, 320
; mov bx, [bp+4] ;yc
; mul bx
; add ax, [bp+6] ;xc
; mov di, ax
; call drawPixel
 
; pop dx
; pop bx
; pop ax
; pop bp
; ret 4

; drawPixel:
; push bp
; mov bp, sp
; push ax
; push dx

; mov dx, 0
; mov dl, 255
; mov [es:di], dl
 
; pop dx
; pop ax
; pop bp
; ret

displayTime:
  pusha
  push es

 ; point ES to BIOS tick count
  mov ax, 0
  mov es, ax
  mov di, 046Ch
  mov ax, [es:di]
  mov dx, [es:di+2]

 ; subtract initial tick count
  sub ax, [initial_tickcount]
  sbb dx, [initial_tickcount+2]

  mov bx, 18
  div bx
 
  push ax ; save seconds
  call printDigit
  pop ax

  call sleep
 call sleep
 call sleep
 call sleep
 call sleep
 call sleep
 call sleep
 call sleep
 call sleep
 call sleep

  pop es
  popa
  ret

 
printDigit:
  pusha
  mov bx, 10
  mov cx, 0

  cmp ax, 0
  jne convertLoop
  push 0
  inc cx
  jmp displayDigits

convertLoop:
  xor dx, dx
  div bx
  push dx
  inc cx
  test ax, ax
  jnz convertLoop

displayDigits:
  mov di, 0
displayLoop:
  pop dx
  add dl, '0'
  mov [time + di], dl
  inc di
 loop displayLoop

  mov byte [time + di], 0

 ; setting graphics segment
  mov ax, 0xA000
  mov es, ax

 ; displaying time on screen
  mov ax, 229
  push ax
  mov ax, time
  push ax
  mov ax, 290
  push ax
  mov ax, 10
  push ax
 call printing_a_string

  popa
  ret

restore_timer_background:
  pusha
  push ds
  push es
  mov ax, 0xA000
  mov es, ax
  mov ax, cs
  add ax, 0x2000
  mov ds, ax
  mov ax, 320
  mul byte[timer_y]
  add ax, [timer_x]
   mov ax , 290
  push ax
  mov ax , 10
  push ax
 call calculatePosition2
  pop di 
 ; mov di, 3490
  mov si, di
  mov cx, 10
  
  restoreLoop:
	push cx
	mov cx, 30
	cld
	rep movsb
	pop cx
	add di, 290
	add si, 290
	loop restoreLoop
pop es
pop ds
  popa
  ret




  
 clock_loop:
 call displayTime
 
 call sleep
 call sleep
 call sleep
 call sleep
 call sleep
 call sleep
 call sleep
 call sleep
 call sleep
 call sleep
 
 call restore_timer_background
 jmp clock_loop