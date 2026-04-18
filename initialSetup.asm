; cs + 0x1000 -> game start
; cs + 0x2000 -> play screen
; cs + 0x3000 -> paused screen
; cs + 0x4000 -> game over screen
; cs + 0x5000 -> pallets + ballons
; first (ballon widdth) * (ballon_height) * 26 reserved for balloons 16380
; rest for pallets 768 * 3 = 2304 bytes
; cs + 0x6000 -> music

PSFile: db "pauseScreen.raw", 0
GOFile: db "gameOver.raw", 0
GSFile: db "gameStart.raw", 0
GPFile: db "b.raw", 0
PSPalFile: db "pauseScreen.raw.pal", 0
GOPalFile: db "gameOver.raw.pal", 0
GSPalFile: db "gameStart.raw.pal", 0
GPPalFile: db "ba1.raw.pal", 0
Balloon: db "bal.raw", 0
BalloonFileSize: dw 0
img: dw 0
destination: dw 0
score : dw 0


initalizeTheGame:
    push bp
    mov bp, sp
    push si
    push ax
    push cx
    push dx
    push bx
    push di

    mov ax, [ballon_width]
    mul word[ballon_height]
    mov bx, 26
    mul bx
    mov [BalloonFileSize], ax

    push 64000
    push [destination]
    push GSFile
    mov ax, cs
    add ax , 0x1000
    push ax
    call loadImage

    push 64000
    push [destination]
    push GPFile
    mov ax, cs
    add ax , 0x2000
    push ax
    call loadImage

    push 64000
    push [destination]
    push PSFile
    mov ax, cs
    add ax , 0x3000
    push ax
    call loadImage

    push 64000
    push [destination]
    push GOFile
    mov ax, cs
    add ax , 0x4000
    push ax
    call loadImage

    mov ax, [BalloonFileSize]
    push ax
    push [img]
    push Balloon
    mov ax, cs
    add ax , 0x5000
    push ax
    call loadImage

    push 768
    push [BalloonFileSize] ; bx = ballonFileSize ; according to qurrat is mein masla aye ga or jab is mein masla aye ga tab ali packages se makeup leke dega
    push GSPalFile
    mov ax, cs
    add ax , 0x5000
    push ax
    call loadPallete
    
    push 768
    mov ax, [BalloonFileSize]
    add ax, 768
    push ax
    push GPPalFile
    mov ax, cs
    add ax , 0x5000
    push ax
    call loadPallete

    push 768
    mov ax, [BalloonFileSize]
    add ax, 768
    add ax, 768
    push ax
    push PSPalFile
    mov ax, cs
    add ax , 0x5000
    push ax
    call loadPallete

    push 768
    mov ax, [BalloonFileSize]
    add ax, 768
    add ax, 768
    add ax, 768
    push ax
    push GOPalFile
    mov ax, cs
    add ax , 0x5000
    push ax
    call loadPallete

    pop di
    pop bx
    pop dx
    pop cx
    pop ax
    pop si
    pop bp
    ret

; initalize_a_ballon:
; push bp
; mov bp, sp
; push si
; push ax
; push cx
; push dx
; push bx
; push di
; mov bx, [cs:freespace]
; shl bx, 1
; mov ax, [cs:freespace_arr + bx]
; mov [cs:freespace], ax

; ;call a random function 
; push 63680
; push 63977
; call random_fun
; pop ax
; ;put this value in [di + bx]
; mov [di_arr + bx], ax
; mov [initial_arr, + bx], 0
; mov [final_arr, + bx], 1
; add [ballon_count_temp],1

; ;! correct thius
; push 0
; push 25
; int3
; call random_fun
; pop ax
; add ax, 'a'
; mov [arr_of_curr_letters + bx], ax

; pop di
; pop bx
; pop dx
; pop cx
; pop ax
; pop si
; pop bp
; ret


; Total chunks = 15 (only the bottom row)
TOTAL_CHUNKS dw 15
; Starting VGA memory offset for bottom row (199 * 320 = 63680)
BOTTOM_ROW_OFFSET dw 63680

; Array to track available chunks (0 = available, 1 = occupied)
chunk_occupied :times 15 dw 0

; Array of chunk indices (0-14) ; itells the index ka kons achunk availabe ha 
available_chunks  : times 15 dw 0

; Counter for available chunks
available_chunk_count :dw 15

;stores which chunk each ballon is using
chunk_indices : times 100 db 0   
; Initialize the chunk system
initialize_position_system:
    push bp
    mov bp, sp
    push si
    push ax
    push cx
    push dx
    push bx
    push di    
    ; Initialize available_chunks array with indices 0-14
    mov ax, 0
    mov bx, 0
    mov cx, [TOTAL_CHUNKS]
    
init_loop:
    mov [available_chunks + bx], ax
    inc ax
    add bx, 2
    loop init_loop
    
    mov ax, [TOTAL_CHUNKS]
    mov word [available_chunk_count], ax
    
    ; Clear chunk_occupied array
    mov bx, 0
    mov cx, [TOTAL_CHUNKS]
clear_loop:
    mov word [chunk_occupied + bx], 0
    add bx, 2
    loop clear_loop

    pop di
    pop bx
    pop dx
    pop cx
    pop ax
    pop si
    pop bp
    ret

; Convert chunk index (0-14) to VGA screen position
; Input: AX = chunk index
; Output: AX = VGA memory offset
chunk_to_position:
    ; [bp + 4] -> chunk_index
    push bp
    mov bp, sp
    push si
    push ax
    push cx
    push dx
    push bx
    push di  

    mov ax, [bp + 4]
    ; Position = BOTTOM_ROW_OFFSET + (chunk_index * BALLOON_WIDTH)
    mov bx, [ballon_width]
    mul bx                         ; AX = chunk_index * 21
    add ax, [BOTTOM_ROW_OFFSET]      ; Add base offset for bottom row
    
    mov [bp + 4],ax
    pop di
    pop bx
    pop dx
    pop cx
    pop ax
    pop si
    pop bp
    ret


get_index_from_di_Arr:
    ;bp + 4 -> dummy
    push bp
    mov bp, sp
    push si
    push ax
    push cx
    push dx
    push bx
    push di

    mov cx, [ballon_count]
    mov bx, 0

    l1:
    cmp [di_arr + bx], -1
    je ret_Ans
    add bx, 2
    loop l1

    ret_Ans:
    mov [bp + 4],bx

     pop di
    pop bx
    pop dx
    pop cx
    pop ax
    pop si
    pop bp
    ret
; Initialize a balloon with chunk-based positioning (bottom row only)
initialize_a_balloon:
    push bp
    mov bp, sp
    push si
    push ax
    push cx
    push dx
    push bx
    push di
    
     ; Check if we have available chunks
    mov ax, [freespace]
    cmp ax, -1
    je no_space_available
    
    ; Check if we have available chunks
    mov ax, [available_chunk_count]
    cmp ax, 0
    je no_space_available
    
    ; Get balloon index
    push bx
    call get_index_from_di_Arr
    pop bx
    
    ; Generate random index for available chunks
    ; ya koi value dega 0 sa 14 mai 
    push 0
    mov ax, [available_chunk_count]
    dec ax
    push ax                        
    call random_fun
    pop ax                         ; Random index in ax
    
    ; ab jo random position ayi usse linked screen position
    push bx                        ; Save balloon index
   
    mov bx, ax ;moving wo random value in bx
    shl bx, 1                      ; Convert to word offset
    mov si, [available_chunks + bx]  ; si = chunk index (0-14)
    
    ; Convert chunk index to VGA position
    mov ax, si
    push ax
    call chunk_to_position         ; AX now contains VGA memory offset
    pop ax
    mov dx, ax                     ; Save position in DX
    
    ; Mark this chunk as occupied
    mov word [chunk_occupied + si], 1
    
    ; Swap with last available chunk
    mov di, [available_chunk_count]
    dec di                         ; Last index
    shl di, 1                      ; Convert to word offset
    
    ; Only swap if we're not already at the last position
    cmp di, bx
    je .skip_swap

    mov ax, [available_chunks + di]
    mov [available_chunks + bx], ax
    
.skip_swap:
    ; Decrease available chunk count
    dec word [available_chunk_count]
    ; Restore balloon index
    pop bx
    
    ; Store the selected position for this balloon
    mov [di_arr + bx], dx          ; Store VGA position
    mov [initial_arr, + bx], 0
    mov [final_arr, + bx], 1
    ; Store chunk index for this balloon (for easier freeing later)
    mov [chunk_indices + bx], si
    
    ; Generate random letter
    push 0
    push 25
    call random_fun
    pop ax
    add ax, 'a'
    mov [arr_of_curr_letters + bx], al
    ; Increment balloon count
    inc word [ballon_count_temp]
    jmp done
    
no_space_available:
    ; Handle case when no chunks are available
    ; All 15 balloon slots in bottom row are occupied
    
done:
    pop di
    pop bx
    pop dx
    pop cx
    pop ax
    pop si
    pop bp
    ret

free_balloon_by_index:
    ;[bp + 4] - >index to be freed
    push bp
    mov bp, sp
    push ax
    push bx
    push si
    
    mov bx, [bp + 4]               ; Get balloon index
    shl bx, 1
    ; Get the chunk index that this balloon occupies
    mov si, [cs:chunk_indices + bx]   ; SI = chunk index (0-14)
    
    ; Mark chunk as available
    mov word [cs:chunk_occupied + si], 0
    
    ; Add chunk index back to available_chunks
    mov bx, [cs:available_chunk_count]
    shl bx, 1                      ; Convert to word offset
    mov [cs:available_chunks + bx], si
    inc word [cs:available_chunk_count]
    
    pop si
    pop bx
    pop ax
    pop bp
    ret 2
