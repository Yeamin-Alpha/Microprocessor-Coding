.MODEL SMALL
.STACK 100H
.DATA
    MSG1 DB "ENTER THE FIRST NUMBER (0-9): $"
    MSG2 DB "ENTER THE SECOND NUMBER (1-9): $"
    MSG3 DB "THE RESULT IS: $"
    DIVZERO DB "ERROR: Cannot divide by zero.$"
    VAL1 DB ?          ; To store the first ASCII digit
    VAL2 DB ?          ; To store the second ASCII digit
    RES DB ?           ; To store the result of the division
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    ; Prompt for the first number
    MOV AH, 09H
    LEA DX, MSG1
    INT 21H
    
    MOV AH, 01H        ; Read the first character
    INT 21H
    SUB AL, 30H        ; Convert ASCII to numeric (0-9)
    MOV VAL1, AL       ; Store the numeric value in VAL1 

    ; Line break
    MOV AH, 02H
    MOV DL, 0AH        ; Line feed
    INT 21H
    MOV DL, 0DH        ; Carriage return
    INT 21H

    ; Prompt for the second number
    MOV AH, 09H
    LEA DX, MSG2
    INT 21H
    
    MOV AH, 01H        ; Read the second character
    INT 21H
    SUB AL, 30H        ; Convert ASCII to numeric (1-9)
    CMP AL, 0          ; Check if the second number is zero
    JE DivisionByZero  ; If the second number is 0, jump to error handling
    MOV VAL2, AL       ; Store the numeric value in VAL2

    ; Line break
    MOV AH, 02H
    MOV DL, 0AH        ; Line feed
    INT 21H
    MOV DL, 0DH        ; Carriage return
    INT 21H

    ; Perform division
    MOV AL, VAL1       ; Move VAL1 into AL (now we are using AL instead of AX)
    XOR AH, AH         ; Clear AH (needed for division, AH:AL)
    DIV VAL2           ; Divide AL by VAL2, result in AL

    ; Store result in RES
    MOV RES, AL

    ; Convert result to ASCII
    ADD RES, 30H       ; Convert numeric value to ASCII

    ; Display the result message
    MOV AH, 09H
    LEA DX, MSG3
    INT 21H

    ; Display the result
    MOV AH, 02H
    MOV DL, RES
    INT 21H

    ; Exit program
    MOV AH, 4CH
    INT 21H

DivisionByZero:
    ; Handle division by zero error
    MOV AH, 09H
    LEA DX, DIVZERO    ; Display error message
    INT 21H

    ; Exit program
    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN
