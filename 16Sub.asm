data segment
num1 dw 7733h
num2 dw 4422h
res dw ?
data ends
 
code segment
assume cs:code,ds:data

mov ax,data
mov ds,ax
mov ax,num1
mov bx,num2
sub ax,bx
mov res,ax

int 3
code ends
end 