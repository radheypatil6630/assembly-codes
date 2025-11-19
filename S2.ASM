data segment
num1 db 05h
num2 db 04h
res dw ?
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov al,num1
mov bl,num2
mul bl
mov res,ax
int 03
code ends
end

