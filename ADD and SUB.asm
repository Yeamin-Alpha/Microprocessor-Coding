.MODEL SMALL
.STACK 100H
.DATA
    MSG1 DB "ENTER THE FIRST NUMBER: $"
    MSG2 DB "ENTER THE SECOND NUMBER: $"
    MSG3 DB "THE RESULT IS: $"
    VAL1 DB "? "       ; To store first ASCII digit
    VAL2 DB "? "       ; To store second ASCII digit
    RES DB "?"        ; To store the result of the addition
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    ; Prompt for the first number
    MOV AH, 09H
    LEA DX, MSG1
    INT 21H
    
    MOV AH, 01H      ; Read the first character
    INT 21H
    SUB AL, 30H      ; Convert ASCII to its numeric equivalent (0-9)
    MOV VAL1, AL     ; Store the numeric value in VAL1

    ; Line break
    MOV AH, 02H
    MOV DL, 0AH      ; Line feed
    INT 21H
    MOV DL, 0DH      ; Carriage return
    INT 21H
    
    ; Prompt for the second number
    MOV AH, 09H
    LEA DX, MSG2
    INT 21H
    
    MOV AH, 01H      ; Read the second character
    INT 21H
    SUB AL, 30H      ; Convert ASCII to its numeric equivalent (0-9)
    MOV VAL2, AL     ; Store the numeric value in VAL2

    ; Line break
    MOV AH, 02H
    MOV DL, 0AH      ; Line feed
    INT 21H
    MOV DL, 0DH      ; Carriage return
    INT 21H

    ; Add the two numbers
    MOV AL, VAL1     ; Move first number into AL
    ADD AL, VAL2     ; Add second number to AL
    MOV RES, AL      ; Store the result in RES

    ; Convert the result back to ASCII
    ADD RES, 30H     ; Convert numeric value to ASCII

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
MAIN ENDP
END MAIN
