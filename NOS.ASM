data segment
num1 db 31H
num2 db 99H
res db
data ends
code segments
assume cs:code,ds:data
mov AX, data
mov ds,ax
mov AL,num1
mov BL,num2
ADD AL,BL
mov res,AL
int 03H
code ends
ends


