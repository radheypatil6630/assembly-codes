data segment
array db 10h,11h,12h,13h,14h,15h,16h,17h,18h,19h
result dw ?
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
lea si,array
mov cl,0ah
mov al,00h
up:add al,[si]
   inc si
jnz last
mov ah,01h
last:loop up
mov result,ax
int 03h
code ends
end


