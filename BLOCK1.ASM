data segment
src db 11h,22h,33h,44h,55h
ast db 5 dup(0)
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
mov cl,05h
lea si,src
lea di,dst
mov ai,[si]
mov[di],al
inc si
inc di
dec cl
jnz up
int d3h
code ends
end