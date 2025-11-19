data segment 
a db 02h
b db 04h
c db 03h
d db 06h
z dw ?
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov al,a
mov bl,b
call sum
mov cl,al

mov al,c
mov bl,d
call sum

mul cl
mov z,ax
int 03h

sum proc
add al,bl
ret
 sum endp
code ends
end


