data segment
num1 dw -100
num2 db 04
qou db ?
rem db ?
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov ax,num1
mov bl,num2


idiv bl
mov qou,al
mov rem,ah
int 03h
code ends
end
