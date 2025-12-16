.MODEL SMALL 
.DATA
N1 DB 94
TEN DB 10  
RES DB '?'
REM DB '?'
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX    
    
    MOV AL,N1

    ;PRINT IN DECIMAL
    XOR AH,AH
    DIV TEN   
    MOV RES,AL
    MOV REM,AH
 
    MOV AH, 02H 
    ADD RES,30H
    MOV DL, RES
    INT 21H  
    
    MOV AH, 02H 
    ADD REM,30H
    MOV DL, REM
    INT 21H 
    
    

MAIN ENDP
END MAIN
    