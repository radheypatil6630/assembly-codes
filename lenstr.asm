data segment
string db"radhey$"
length db 0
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
exit :mov length,al
int 03h
code ends
end
