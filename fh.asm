[org 0x0100]
jmp start

filename: db "test.txt", 0
handle: dw ?
num: db 10
sizeR: dw 3
data: db "ali", 0
data1: db "ddd", 0
data_ptr: db 0

start:

    ; ;Creating file.,ddx
    ; mov ah, 3Ch ; DOS create file
    ; mov cx, 0 ; attribute
    ; mov dx, filename ; filename in ASCIIZ
    ; int 21h

    ;Opening file
    mov cx, 0 ; attribute
    mov ah, 3Dh
    mov al, cl ; open attribute: 0 - read-only, 1 - write-only, 2 -read&write
    mov dx, filename ; ASCIIZ filename to open
    int 21h
    mov [handle], ax ;update handle after opening each time because the value of handle changes with different opening modes

    ;Reading file
    mov bx, [handle] ; handle we get when opening a file
    mov ah, 0x3F
    mov cx, [num] ; number of bytes to read
    mov dx, data_ptr; were to put read data
    int 21h

    ;Closing file
    mov bx, [handle] ; file handle
    mov ah, 0x3E
    mov al, 0x00
    int 21h


    ;Opening file
    mov cx, 2 ; attribute
    mov ah, 3Dh
    mov al, cl ; open attribute: 0 - read-only, 1 - write-only, 2 -read&write
    mov dx, filename ; ASCIIZ filename to open
    int 21h
    mov [handle], ax

    ;Appending file -> file should be opened in read-write mode
    mov ah, 42h    ; Function 42h (LSEEK)
    mov al, 0      ; Position relative to end of file
    mov cx, 0
    mov dx, 0X3      ; cx:dx you can have an offset of a 32 bit number while appending in a file
    mov bx, [handle] ; File handle
    int 21h        ; Call DOS service (current position is now end of file)


    ;Writing file
    mov bx, [handle] ; file handle
    mov ah, 0x40
    mov cx, [sizeR] ; num of bytes to write
    mov dx, data1 ; data to write
    int 21h


    ;Appending file -> file should be opened in read-write mode
    mov ah, 42h    ; Function 42h (LSEEK)
    mov al, 1      ; Position relative akhri dafa jahan type huwa
    mov cx, 0
    mov dx, 0X3      ; cx:dx you can have an offset of a 32 bit number while appending in a file
    mov bx, [handle] ; File handle
    int 21h        ; Call DOS service (current position is now end of file)


    ;Writing file
    mov bx, [handle] ; file handle
    mov ah, 0x40
    mov cx, [sizeR] ; num of bytes to write
    mov dx, data1 ; data to write
    int 21h

    ;Closing file
    mov bx, [handle] ; file handle
    mov ah, 0x3E
    mov al, 0x00
    int 21h

    ; ;Deleting file
    ; mov ah, 41h
    ; mov dx, filename ; ASCIIZ filename to delete
    ; int 21h

mov ax, 0x4C00
int 0x21