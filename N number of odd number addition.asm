.MODEL SMALL
.STACK 100H
.DATA
    MSG1 DB "Enter the value of n: $"
    
          
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 09H
    LEA DX, MSG1
    INT 21H

    MOV AH, 01H
    INT 21H
    SUB AL, 30H
    MOV CL, AL
    MOV CH, 0
    MOV BL, 0

L:
    TEST AL,1
    JNZ M 
    ADD AL,2
    
M:
    ADD BL,AL

    LOOP L  
    
    MOV AH,02H      
    MOV DL,0AH
    INT 21H
    MOV DL,0DH
    INT 21H    
    
    MOV AH,02H
    MOV DL,BL
    ADD DL,30H
    INT 21H
    
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
