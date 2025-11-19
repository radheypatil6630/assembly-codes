data segment
string1 dw 8988h
odd dw 0
even dw 0
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov ax,string1
ror ax,1
jnc dn
rol ax,1
mov odd,ax
jmp exit
dn:rol ax,1
mov even,bx
exit:

int 03h
code ends
end

