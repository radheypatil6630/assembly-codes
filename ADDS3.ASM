Data segment
num1 db 07
num2 db 05
res db ?
Data ends

code segment
assume cs: code,ds:data
mov ax,data
mov ds,ax
mov al,num1
mov bl,num2
add al,bl
mov res,al
int 03h 
code ends
end


