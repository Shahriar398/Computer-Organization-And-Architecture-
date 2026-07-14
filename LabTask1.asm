.MODEL SMALL
.STACK 100H

.DATA
NEWLINE DB 0AH, 0DH, '$'
INPUTMSG1 DB 'INPUT1:$'
INPUTMSG2 DB 'INPUT2:$'
OUTPUTMSG DB 'OUTPUT:$'
SPACEMSG DB ' $'
INPUT01 DB ?
INPUT02 DB ?


.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AH, 9
    LEA DX, INPUTMSG1
    INT 21H
    
    MOV AH, 1
    INT 21H
    MOV INPUT01, AL
    
    MOV AH, 9
    LEA DX, NEWLINE
    INT 21H
    
    MOV AH, 9
    LEA DX, INPUTMSG2
    INT 21H
    
    MOV AH, 1
    INT 21H
    MOV INPUT02, AL
    
    MOV AH, 9
    LEA DX, NEWLINE
    INT 21H
    
    MOV AH, 9
    LEA DX, OUTPUTMSG
    INT 21H
    
    MOV AH, 2
    MOV DL, INPUT02
    INT 21H
    
    MOV AH, 9
    LEA DX, SPACEMSG
    INT 21H
    
    MOV AH, 2
    MOV DL, INPUT01
    INT 21H
    
    MOV AH, 4CH
    INT 21H
    
    MAIN ENDP
END MAIN
    
     
