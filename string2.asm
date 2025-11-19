data segment
string db "radhey$"
data ends

extra segment
string2 db 8 dup(0)
extra ends

code segment
assume cs:code,ds:data,es:extra
mov ax,data
mov ds,ax
mov es,ax
lea si,string 
lea di,string2
mov cl,08h
cld
rep movsb
int 03h
code ends
end



