
loadPallete:
    ;[bp + 4] -> segment
    ;[bp + 6] -> filename
    ;[bp + 8] -> destination
    ;[bp + 10] -> bytes to read
    push bp
    mov bp, sp
    sub sp, 2
    push si
    push ax
    push cx
    push dx
    push bx
    push di
    push es
    push ds
   

    ;Opening file
    mov cx, 0 ; attribute
    mov ah, 3Dh
    mov al, cl ; open attribute: 0 - read-only, 1 - write-only, 2 -read&write
    mov dx, [bp + 6] ;ds:dx should point at the file name... ASCIIZ filename to open
    int 21h
    mov [bp - 2], ax ;update handle after opening each time because the value of handle changes with different opening modes
    
    ;DONOT HARDCORE VALUES OF SEGMENT
    mov ds,[bp + 4]
  
    ;Reading file
    mov bx, [bp - 2] ; handle we get when opening a file
    mov ah, 0x3F
    mov cx, [bp + 10] ; number of bytes to read
    mov dx, [bp + 8];ds:dx should have the destination were to put read data
    ;kisi aur jagah rakhna to des mai offset aur [des] likh denA
    int 21h
        

    pop ds
    pop es
    pop di
    pop bx
    pop dx
    pop cx
    pop ax
    pop si
    mov sp, bp
    pop bp
    ret 8


executePallete:
    ;[bp + 4] -> segment
    ;[bp + 6] -> offset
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


    ;DONOT HARDCORE VALUES OF SEGMENT
    mov ds,[bp + 4]

    push ds
    pop es
    mov dx, [bp+6] ;moving offest of new palette into es:dx
    mov cx, 256 ;no of colors to be changed
    mov bx, 0   ;starting offset from where you want the change
    mov ax, 1012h
    int 10h
        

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





    


loadImage:
    ;[bp + 4] -> segment
    ;[bp + 6] -> filename
    ;[bp + 8] -> destination
    ;[bp + 10] -> bytes to read
    push bp
    mov bp, sp
    sub sp, 2
    push si
    push ax
    push cx
    push dx
    push bx
    push di
    push es
    push ds
   

    ;Opening file
    mov cx, 0 ; attribute
    mov ah, 3Dh
    mov al, cl ; open attribute: 0 - read-only, 1 - write-only, 2 -read&write
    mov dx, [bp + 6] ;ds:dx should point at the file name... ASCIIZ filename to open
    int 21h
    mov [bp - 2], ax ;update handle after opening each time because the value of handle changes with different opening modes
    
    ;DONOT HARDCORE VALUES OF SEGMENT
    mov ds,[bp + 4]
  
    ;Reading file
    mov bx, [bp - 2] ; handle we get when opening a file
    mov ah, 0x3F
    mov cx, [bp + 10] ; number of bytes to read
    mov dx, [bp + 8];ds:dx should have the destination were to put read data
    ;kisi aur jagah rakhna to des mai offset aur [des] likh denA
    int 21h

    

        
    ;Closing file
    ; mov ax, 0x20b7
    ; mov ds,ax
    ; mov bx, [handle] ; file handle
    ; mov ah, 0x3E
    ; mov al, 0x00
    ; int 21h

    pop ds
    pop es
    pop di
    pop bx
    pop dx
    pop cx
    pop ax
    pop si
    mov sp, bp
    pop bp
    ret 8

executeBackground:
    ;[bp + 4] -> segment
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
   
    ;DONOT HARDCORE VALUES OF SEGMENT
    mov ds,[bp + 4]
    
    mov ax, 0xA000
    mov es, ax
    xor si, si ;loading offest of image into si
    xor di, di  ;pointing di to start of screen
    mov cx, 320*200 ;moving amount of pixels into cx -> 64,000 pixels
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
