multiply macro no1,no2,res
mov al,no1
mov bl,no2
mul bl
mov res,ax
endm

data segment 
num1 db 07h
num2 db 04h
result dw ?
data ends

code segment
assume cs:code,ds:data
mov ax,data
mov ds,ax
multiply num1,num2,result
int 03h
code ends
end