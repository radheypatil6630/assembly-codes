data segment 
hex dw 4d2h
bcd dw 0
data ends

code segment 
assume cs:code,ds:data
mov ax,data
mov ds,ax

mov ch,00h    ;Digit counter
mov bx,0ah    ;Division factor
mov ax,hex    ;Load hex number

rpt:
mov dx,00
div bx        ;Divide by 10
push dx       ;Store remainder on stack  
inc ch        ;Increment digit counter
cmp ax,0ah    ;Compare quotient > 10 then repeat 
jge rpt       ;Division operation

inc ch        ;Increment digit counter
mov cl,12     ;Initialize shift counter

rpt3:
and ax,0fh    ;Mask lower nibble
shl ax,cl     ;Shift digit to appropriate position

add bcd,ax    ;Add with bcd
sub cl,4      ;Decrement shift counter
pop ax        ;Read next BCD digit
dec ch        ;Decrement digit counter
jnz rpt3      ;Is digit ≠ last digit then repeat 
              ;same shift and add operation
mov ah,4ch    ;Terminate the program
int 03h
code ends
end



