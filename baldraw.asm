
; img : incbin "ba1.raw"

; ; float:
; ;     push bp
; ;     mov bp,sp

; ;     pop bp
; ;     ret

; draw_ballon:
;     ;loading the image
;     mov ax, 0xA000
;     mov es, ax
;     mov si, img ;loading offest of image into si
;     mov di, 320*150  ;pointing di to start of screen
   
    
;     mov cx, 30  ;height
;     loadBalloon:
;         push cx
;         mov cx, 21 ;width , moving amount of pixels into cx -> 64,000 pixels
;         rep movsb
;         pop cx
;         add di, 299
;     loop loadBalloon
;     ret

    
   