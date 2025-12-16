.MODEL SMALL
.DATA


.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AL, 00000011B
    MOV BL, AL
    MOV CX, 8

L:
    TEST BL, 80H
    JZ ZERO
    JNZ ONE

ZERO:
    MOV AH, 02H
    MOV DL, '0'
    INT 21H
    JMP NEXT

ONE:
    MOV AH, 02H
    MOV DL, '1'
    INT 21H
    JMP NEXT

NEXT:
    SHL BL, 1
    LOOP L

EXIT:
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
