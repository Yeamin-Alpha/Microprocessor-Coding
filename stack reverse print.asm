.MODEL SMALL 
.STACK 100H
.DATA

STR DW "123456$"  
STR1 DW 0AH,0DH,"REVERSE IS:$"

.CODE
MAIN PROC

MOV AX, @DATA
MOV DS,AX
       
       MOV AH, 09H
       LEA DX, STR
       INT 21H   
       
                   
       LEA SI,STR
       PUSH [SI]
       
       INC SI  
       PUSH [SI] 
       
       INC SI 
       PUSH [SI] 
       
       INC SI
       PUSH [SI] 
       
       INC SI 
       PUSH [SI] 
       
       INC SI 
       PUSH [SI]  
       
       MOV AH, 09H
       LEA DX, STR1
       INT 21H
        
       POP DX
       MOV AH, 02H
       INT 21H
       DEC SI
       
       POP DX
       MOV AH, 02H
       INT 21H
       DEC SI 
       
       POP DX
       MOV AH, 02H
       INT 21H
       DEC SI 
       
       POP DX
       MOV AH, 02H
       INT 21H
       DEC SI
       
       POP DX
       MOV AH, 02H
       INT 21H
       DEC SI 
       
       POP DX
       MOV AH, 02H
       INT 21H
  
 MAIN ENDP
END MAIN
