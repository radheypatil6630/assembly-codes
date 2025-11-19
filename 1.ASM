data segment
hex dw 4d2h
bcd dw ?
data ends

code segment 
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov ch,00h
mov bx,0ah
and ax,hex

up:
mov dx,00
div bx
push dx
inc ch
cmp ax,0ah
jge up

inc ch
mov cl,12
up2:
and ax,0fh
shl ax,cl
add bcd,ax
sub cl,4
pop ax
dec ch
jnz up2

mov ah,4ch
int 21h
code ends
end

