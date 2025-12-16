.MODEL SMALL
.STACK 100H
.DATA

STR DB "CHECK$"

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX  

    LEA SI, STR

PRINT_LOOP:
    MOV AL, [SI]
    CMP AL, '$'
    JE END_PRINT
    
    MOV AH, 02H 
    MOV DL, AL
    INT 21H
    INC SI
    LOOP PRINT_LOOP

END_PRINT:
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
