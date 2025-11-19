data segment
strings db "radhey$"
stringd db "munna$"

data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
lea si,strings 
up:
mov al,[si]
cmp al,$
je exit

inc si
jmp up

exit:
lea di,stringd
mov al,[di]
mov [si],al
inc si
inc di

exit1:
mov [si],al
mov ah,07h
code ends
end


