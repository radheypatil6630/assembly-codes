data segment
string db "good$"
string2 db "morning$"
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
lea si,string
up:mov al,[si]
 cmp al,"$"
je exit
inc si
jmp up

exit:lea di,string2
up1:mov al,[di]
 cmp al,"$"
je exit1
inc di
jmp up1

exit1:mov al,"$"
mov [di],al

mov ah,05h

int 03h
code ends
end
