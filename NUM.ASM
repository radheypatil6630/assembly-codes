data segment
num db 31H
num db 99H
res db ?
data ends
code segments
mov AX ,data
mov ds ,ax
mov AL, num1
mov BL, num2
ADD AL,BL
mov res,AL
INT 03H
code ends
end


