data segment
array db 15h,45h,08h,55h,32h
smallest db 00h
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov cx,04h
LEA SI,array
mov al,[SI]
up: inc SI
    cmp al,[SI]
    jc dn  
 mov al,[SI]
dn: dec cx
    jnz up
mov smallest,al
int 03h
code ends 
end
