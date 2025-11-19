
data segment
num1 db -07h
num2 db 04h
res dw ?
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,Ax
mov al,num1
mov bl,num2
imul bl
mov res,ax
int 03h
code ends
end





