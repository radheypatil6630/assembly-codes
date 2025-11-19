
data segment
num1 db 08h
num2 db 03h
Res db ?
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov al,num1
mov bl,num2
mov AH ,00H
mov BH ,00H
mul BL
AAM
mov res,Ax
JNC DN
inc CH
DN: mov cl,al
int 03h
code ends
end









