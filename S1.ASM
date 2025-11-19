Data segment
num1 dw 5345h
num2 dw 5678h
res dw ?
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov ax,num1
mov bx,num2
add ax,bx
mov res,ax
int 03h
code ends
end