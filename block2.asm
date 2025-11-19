data segment
array db 01h,02h,03h,04h,05h
dst db 5 dup(0)
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov cl,05h
lea si,array
lea di,dst

up:mov al,[si]
mov [di],al
inc si
inc di
jnz up
int 03h
code ends
end

