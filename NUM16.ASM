data segment
num1 db 07H
num2 db 04H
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
int 03H
code ends
end




