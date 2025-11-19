data segment
string db "good morning"
rev db 12 dup(0)
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
lea si,string
lea di,rev
mov cl,0ch
add di,0ch
up:
mov al,[si]
mov [di],al
inc si
dec di
loop up
int 03h
code ends
end