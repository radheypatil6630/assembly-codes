data segment
num1 dw 0005h
num2 dw 0004h
resl dw ?
resh  dw ?
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov ax,num1
mov bx,num2
mul bx
mov resl,ax
mov resh,dx
int 03h
code ends
end
 