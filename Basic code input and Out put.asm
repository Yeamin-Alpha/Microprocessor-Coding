.MODEL SMALL  
.STACK 100H
.DATA
MSG1 DB "WE LOVE ASSEMBLY CLASS $"
MSG2 DB "AGREED? $"    
MSG3 DB "YOUR ANSWER IS: $"
CHAR DB '?'

.CODE  
MAIN PROC
MOV AX, @DATA
MOV DS,AX
         
MOV AH,02H
MOV DL,07H
INT 21H         
         
MOV AH,09H  ;Show everything until stoppage which is $
LEA DX,MSG1
INT 21H  

MOV AH,02H  ;Display single value
MOV DL,0AH  ;new line
INT 21H
MOV DL,0DH  ;To move the cursor to start else it starts from the line it lefts
INT 21H


MOV AH,09H
LEA DX,MSG2
INT 21H
 
;MOV AH,02H
;MOV DL,CHAR
;INT 21H
       
MOV AH, 01H  ;Input
INT 21H 

MOV CHAR,AL   ;take the input 
MOV DL,CHAR   ;Store the input
 
MOV AH,02H  
MOV DL,0AH
INT 21H  
MOV DL,0DH
INT 21H

MOV AH,09H
LEA DX ,MSG3
INT 21H     
           
MOV AH,02H
MOV DL,07H
INT 21H

MOV AH, 02H
MOV DL,CHAR
INT 21H

       
MOV AH,4CH   ;terminate progream
INT 21H    
  

MAIN ENDP
END MAIN