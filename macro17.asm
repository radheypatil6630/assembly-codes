data segment
a db 02h
b db 04h
c db 02h
y dw ?
data ends

var macro p,q,r
mov al,p
mul al
mov bx,ax
mov al,q
mul al
mov bx,ax
mov al,r
mul al
endm

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
var a,b,c
add ax,bx
mov bx,ax
add ax,bx
mov y,ax
int 03h
code ends
end



