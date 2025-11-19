data segment
num dw 5648h
zeros dw ?
ones dw ?
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov ax,num
mov bx,00h
mov cx,10h
mov dx,00h

up:rol ax,1
jc one
inc bx
jmp next
one:inc dx
next:
dec cx
jnz up
mov zeros,bx
mov ones,dx
int 03h
code ends
end



