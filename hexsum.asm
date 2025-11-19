data segment
array db 10h,20h,30h,40h,50h
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov cl,05h
mov ax,0000h
mov bx,0000h
lea si,array
up:mov bl,[si]
add al,bl
daa
jnz next
inc ah
next :inc si
loop up
int 03h
code ends
end

