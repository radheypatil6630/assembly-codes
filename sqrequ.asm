data segment
array db 10h,24h,02h,05h,17h

data ends
code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov bl,04h
up1:lea si,array
mov cl,04h
up:mov al,[si]
cmp al,[si+1]
jnz dn
xchg al,[si+1]
mov [si],al
dn:inc si
loop up
dec bl
jnz up1
int 03h
code ends
 end