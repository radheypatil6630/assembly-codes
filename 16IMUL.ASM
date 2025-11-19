data segment
num1 dw -0007h
num2 dw 0004h
res dd ?
data ends
 
code segment
assume cs:code,ds:data

mov ax,data
mov ds,ax
mov ax,num1
mov bx,num2
Imul bx
mov res,ax

int 03h
code ends
end 