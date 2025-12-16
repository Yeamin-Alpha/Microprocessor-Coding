.MODEL SMALL
.STACK 100H

.DATA
    MSG DB "Enter characters (press ENTER to stop): $"
    RES DB "You entered: $"

    C DB ?
    W DB ?
    S DB ?
    

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 09H
    LEA DX, MSG
    INT 21H

    MOV SI, 0
    MOV C,0
    MOV W,1
    MOV S,0

READ_LOOP:
    MOV AH, 01H
    INT 21H
    CMP AL, 0DH
    JE DISPLAY_INPUT 
    
    INC C
    CMP AL,' '
    JE WORD
    CMP AL, '.'
    JE SEN
    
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
    
    MOV AH, 02H
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
    
    MOV AL, C
    ADD AL, 30H    
    MOV AH, 02H 
    MOV DL, AL
    INT 21H   
    
    MOV AH, 02H
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H   
    
    MOV AL, W
    ADD AL, 30H    
    MOV AH, 02H 
    MOV DL, AL
    INT 21H   
    
    MOV AH, 02H
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
    
    MOV AL, S
    ADD AL, 30H    
    MOV AH, 02H 
    MOV DL, AL
    INT 21H

    MOV AH, 4CH
    INT 21H  
    
WORD:
    INC W
    JMP READ_LOOP  
SEN:
    INC S
    JMP READ_LOOP       

MAIN ENDP
END MAIN
