DATA SEGMENT
src Dw 0001H,0002H,0003H,0004H,0005h
dst Dw 5 DUP(0)
DATA ENDS
 
CODE SEGMENT
ASSUME CS:CODE,DS:DATA

MOV AX,DATA
MOV DS,AX
MOV CX,05h
LEA SI,src
LEA DI,dst

loop: mov ax,[si]
      mov[di],ax
      inc si
      inc si
      inc di
      inc di
dec cx
jnz loop
INT 03h
CODE ENDS
END 