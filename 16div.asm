data segment
num1 dd 0000100
num2 dw 0004
qou dw ?
rem dw ?
data ends

code segment
assume cs:code,ds:data
mov ax,word ptr num1
mov dx,word ptr num+2
div bx,num2

div bx
mov qou,ax
mov rem,dx
int 03h
code ends
end
