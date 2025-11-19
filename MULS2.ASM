data segment
num1 dw -05h
num2 dw 04h
resl dw ?
resh dw ?
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov ax,num1
mov bx,num2
imul bx
mov resl,ax
mov resh,dx
int 03h
code ends
end
