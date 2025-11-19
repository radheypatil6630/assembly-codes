data segment 
num1 dw 500
num2 dw 600
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov si,num1
mov di,num2
mov bl,[si]

mov al,[si]

mov cl,04h
ror al,cl
mov dl,0ah
mul dl
add al,bl
mov [di],al
code ends
end

