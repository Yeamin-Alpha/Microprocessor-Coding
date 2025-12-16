.MODEL SMALL
.STACK 100H

.DATA
    MSG DB "Enter characters (press ENTER to stop): $"
    RES DB "You entered: $"
    INPUT_END DB "$"


.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 09H
    LEA DX, MSG
    INT 21H

    MOV SI, 0


READ_LOOP:
    MOV AH, 01H
    INT 21H
    CMP AL, 0DH
    JE DISPLAY_INPUT 
    
    
    MOV [SI], AL
    INC SI
    JMP READ_LOOP

DISPLAY_INPUT:
    MOV [SI], '$'

    MOV AH, 02H
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H

    MOV AH, 09H
    LEA DX, RES
    INT 21H

    LEA DX, [0]
    MOV AH, 09H
    INT 21H
    

MAIN ENDP
END MAIN
