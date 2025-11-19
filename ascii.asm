data segment
bcd db 0,1,2,3,4,5,6,7,8,9
ascii db 10 dup(0)
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov cl,0ah
lea si,bcd
up :mov al,[si]
add al,30h
mov [di],al
inc si
inc di
dec cl
jnz up
int 03h
code ends
end
