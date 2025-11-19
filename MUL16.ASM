data segment
no1 dw 0007h
no2 dw 0004h
resl dw ?
resh dw ?
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov ax,no1
mov bx,no2
mul bx
mov resl,ax
mov resh,dx
int 03h
code ends
end


