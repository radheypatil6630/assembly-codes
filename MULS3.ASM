data segment
src db 11h,22h,33h,44h,55h
dst db 5 dup (0)
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
lea si,src
lea di,dst
mov cl,05h
up:mov al,[si]
mov [di],al
inc si
inc di
dec cl
jnz up
int 03h
code ends
end
