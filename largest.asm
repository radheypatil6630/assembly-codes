data segment
array db 12h,32h,45h,37h,67h
largest db ?
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov cx,04h
lea si,array
mov al,[si]
up:inc si
cmp al,[si]
jc dn
mov al,[si]
dn:loop up
mov largest,al
int 03h
code ends
end

