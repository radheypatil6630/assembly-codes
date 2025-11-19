data segment 
a db 04h
res dw ?
data ends 

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax

mov al,a
mov cl,al
dec cl
call fact
int 03h
fact proc
mov bl,al
up:dec bl
mul bl 
loop up
ret
fact endp
mov res,ax
code ends
end
 












































