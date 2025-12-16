.MODEL SMALL
.STACK 100H
.DATA
PROMPT1 DB "Enter first number (0-9): $"
PROMPT2 DB "Enter second number (0-9): $"

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    LEA DX, PROMPT1
    MOV AH, 09H
    INT 21H

    MOV AH, 01H
    INT 21H
    SUB AL, '0'
    MOV BL, AL

    LEA DX, PROMPT2
    MOV AH, 09H
    INT 21H

    MOV AH, 01H
    INT 21H
    SUB AL, '0'
    MOV CL, AL

    MOV AL, BL
    MUL CL

    XOR CX, CX
    MOV BX, 10

DIV_LOOP:
    XOR DX, DX
    DIV BX
    ADD DL, '0'
    PUSH DX
    INC CX
    TEST AL, AL
    JNZ DIV_LOOP

PRINT_LOOP:
    POP DX
    MOV AH, 02H
    INT 21H
    LOOP PRINT_LOOP

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
