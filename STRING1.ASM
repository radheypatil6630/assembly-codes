data segment
str1 db "COMPUTER$"
data ends

extra segment
str2 db 8 dup(0)
extra ends

code segment
assume cs:code,ds:data,es:extra
mov ax,data
mov ds,ax
mov es,ax
lea si,str1
lea di,str2 
mov cl,08h
cld
rep movsb
int 03h
code ends
end



