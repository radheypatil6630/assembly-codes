
data segment
num1 dw 0508h
num2 db 02h
Res dw ?
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov ax,num1
mov cl,num2

AAD
DIV CL
mov Res, ax
int 03h
code ends
end









