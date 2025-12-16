.MODEL SMALL
.STACK 100H
.DATA
N1 DB 5
N2 DB 3

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AL, N1
    MOV BL, N2
    MUL BL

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
