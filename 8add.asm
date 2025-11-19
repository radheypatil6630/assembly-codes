data segment
num1 db 21h
num2 db 10h
res db 0
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov al,num1
add al,num2
mov res,al
int 03h
code ends
end


