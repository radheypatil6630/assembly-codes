data segment 
num1 db 05h
res dw 0
data ends 

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax

mov al,num1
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
 endp
mov res,ax
code ends
end
 












































