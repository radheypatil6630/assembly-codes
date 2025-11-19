
data segment
num1 db 09h
num2 db 06h
Res db ?
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov al,num1
mov bl,num2
sub al,bl
mov res,al
int 03h
code ends
end









