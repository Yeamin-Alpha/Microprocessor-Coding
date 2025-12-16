.MODEL SMALL 
.DATA
N1 DB 2
N2 DB 3    

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX    
    
    MOV AL,N1
    MOV BL,N2
    MUL BL
    
    MOV AH, 02H 
    ADD AL,30H
    MOV DL, AL
    INT 21H    
    
    MOV AH, 4CH
    INT 21H
    
MAIN ENDP
END MAIN
    