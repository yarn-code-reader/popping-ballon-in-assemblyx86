[org 0x0100]
jmp start

;loading image and the palette
img : incbin "gamePlay.raw"
pal : incbin "gamePlay.raw.pal"


bresenhamCircle:
    push bp
    mov bp, sp
    push ax
    push bx
    push cx
    push dx
    push si
    push di

    mov ax, 0 ;x = r
    mov bx, [bp+4] ;y = r
    mov dx, 3
    mov cx, bx
    shl cx, 1
    sub dx, cx ;p = 3-2r

    mov cx, [bp+8] ;xc
    push cx
    mov cx, [bp+6] ;yc
    push cx
    mov cx, ax ;x = r
    push cx
    mov cx, bx ;y = r
    push cx
    call drawCirclePoints
    mov si, ax
    mov di, bx
  
    l1:
        mov si, ax
        add ax, 1
        cmp dx, 0
        jl value1
        jge value2
        value1:
            add dx, 6
            mov cx, ax
            shl cx, 2
            add dx, cx
            jmp cond
        value2:
            sub bx, 1
            add dx, 10
            mov cx, ax
            sub cx, bx
            shl cx, 2
            add dx, cx
        cond:
            mov cx, [bp+8] ;xc
            push cx
            mov cx, [bp+6] ;yc
            push cx
            mov cx, ax ;x = r
            push cx
            mov cx, bx ;y = r
            push cx
            call drawCirclePoints
            cmp ax, bx
            jle l1

    ending:
        pop di
        pop si
        pop dx
        pop cx
        pop bx
        pop ax
        pop bp
        ret 6

drawCirclePoints:
    ;bp+4, y = ax
    ;bp+6, x  = bx
    ;bp+8, yc  = cx
    ;bp+10, xc  = dx

    push bp
    mov bp, sp
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    mov ax, [bp+4] ;y
    mov bx, [bp+6] ;x
    mov cx, [bp+8] ;yc
    mov dx, [bp+10] ;xc
    mov si, dx
    mov di, cx
    push si
    push di
    call calculatePosition ;center
 
    mov si, 0
    mov si, dx
    add si, bx ;xc+x
    mov di, 0
    add di, ax
    add di, cx ;yc+y
    push si
    push di
    call calculatePosition ;1

    mov si, 0
    add si, dx
    sub si, bx ;xc-x
    mov di, 0
    add di, ax
    add di, cx ;yc+y
    push si
    push di
    call calculatePosition ;2
   
    mov si, 0
    add si, dx
    add si, bx  ;xc+x
    mov di, 0
    add di, cx
    sub di, ax ;yc-y
    push si
    push di
    call calculatePosition ;3
  
    mov si, 0
    add si, dx
    sub si, bx ;xc-x
    mov di, 0
    add di, cx
    sub di, ax ;yc-y
    push si
    push di
    call calculatePosition ;4
  
    mov si, 0
    add si, dx
    add si, ax ;xc+y
    mov di, 0
    add di, cx
    add di, bx ;yc+y
    push si
    push di
    call calculatePosition ;5
    
    mov si, 0
    add si, dx
    sub si, ax ;xc-y
    mov di, 0
    add di, cx
    add di, bx ;yc+y
    push si
    push di
    call calculatePosition ;6
   
    mov si, 0
    add si, dx
    add si, ax ;xc+y
    mov di, 0
    add di, cx
    sub di, bx ;yc-y
    push si
    push di
    call calculatePosition ;7
  
    mov si, 0
    add si, dx
    sub si, ax ;xc-y
    mov di, 0
    add di, cx
    sub di, bx ;yc-y
    push si
    push di
    call calculatePosition ;8

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    pop bp
    ret 8

calculatePosition:
    push bp
    mov bp, sp
    push ax
    push bx
    push dx
   
    mov ax, 320
    mov bx, [bp+4] ;yc
    mul bx
    add ax, [bp+6] ;xc
    mov di, ax
    call drawPixel
    
    pop dx
    pop bx
    pop ax
    pop bp
    ret 4

drawPixel:
    push bp
    mov bp, sp
    push ax
    push dx

    mov dx, 0
    mov dl, 255
    mov [es:di], dl
    
    pop dx
    pop ax
    pop bp
    ret
start:
    ;going into graphic mode
    mov ax , img
    mov ax, 0x13
    int 0x10
    
    ;changing the palette through one interrupt
    mov dx, pal ;moving offest of new palette into dx
    mov cx, 256 ;no of colors to be changed
    mov bx, 0   ;starting offset from where you want the change
    mov ax, 1012h
    int 10h
    
    ;loading the image
    mov ax, 0xA000
    mov es, ax
    mov si, img ;loading offest of image into si
    xor di, di  ;pointing di to start of screen
    mov cx, 320*200 ;moving amount of pixels into cx -> 64,000 pixels
    rep movsb

    mov ax, 160 ;xc
    push ax
    mov ax, 100 ;yc
    push ax
    mov ax, 10 ;r
    push ax
    call bresenhamCircle

    mov ax, 110 ;xc
    push ax
    mov ax, 100 ;yc
    push ax
    mov ax, 10 ;r
    push ax
    call bresenhamCircle
    ;OPTIONAL : wait for keypress before exit
    mov ah, 0
    int 0x16

    ;going back to text mode
    mov ax, 0x0003      
    int 0x10

    mov ax , 0x4c00
    int 21h