code segment
assume cs:code
mov ax,3000h
mov ds,ax
mov ax,4000h
mov es,ax
mov cx,0000h
mov si,0000h
mov di,0000h
back:mov al,[si]
xchg al,[di]
mov [si],al
inc si
inc di 
loop back
int 03h
code ends
end


