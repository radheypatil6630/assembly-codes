data segment
num1 db 84H
num2 db 28H
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov al,num1
mov bl,num2
add al,bl
DAA
JNC dn
dn:mov cl,al
int 3H
code ends
end







