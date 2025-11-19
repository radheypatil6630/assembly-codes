DATA SEGMENT

src Db 01H,02H,03H,04H,05h
dst Db 5 DUP(0)
DATA ENDS
 
CODE SEGMENT
ASSUME CS:CODE,DS:DATA

MOV AX,DATA
MOV DS,AX
MOV CL,05h
LEA SI,src
LEA DI,dst

loop: mov ax,[si]
      mov[di],ax
      inc si
      
      inc di
      
dec cl
jnz loop
INT 03h
CODE ENDS
END 