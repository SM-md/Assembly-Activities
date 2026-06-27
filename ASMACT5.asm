.MODEL SMALL
.STACK 100H

PRINT_STR MACRO STRING
    LEA DX, STRING
    MOV AH, 09h
    INT 21h
ENDM

NEWLINE MACRO
    MOV AH, 02h
    MOV DL, 0Dh
    INT 21h
    MOV DL, 0Ah
    INT 21h
ENDM

.DATA
    EvenCount DB 0
    OddCount  DB 0

    msgPrompt DB 'Enter a digit (0 to stop): $'
    msgEven   DB 'Total EVEN numbers: $'
    msgOdd    DB 'Total ODD numbers:  $'
    
    tree1     DB '       * .    * .   *', 0Dh, 0Ah, '$'
    tree2     DB '   .   / \   * .      * .', 0Dh, 0Ah, '$'
    tree3     DB '      /   \         MERRY CHRISTMAS', 0Dh, 0Ah, '$'
    tree4     DB '   * /_____\    * (Press 0 to End)', 0Dh, 0Ah, '$'
    tree5     DB '       | |      .   * .       *', 0Dh, 0Ah, '$'
    lineDiv   DB '   ------------------------------------', 0Dh, 0Ah, '$'

.CODE
MAIN PROC
    MOV AX, SEG EvenCount
    MOV DS, AX

    PRINT_STR tree1
    PRINT_STR tree2
    PRINT_STR tree3
    PRINT_STR tree4
    PRINT_STR tree5
    PRINT_STR lineDiv
    NEWLINE
    
INPUT_LOOP:
    PRINT_STR msgPrompt

    MOV AH, 01h
    INT 21h
    
    CMP AL, '0'
    JE  DISPLAY_RESULTS

    CMP AL, '1'
    JB  SKIP_INPUT
    CMP AL, '9'
    JA  SKIP_INPUT

    TEST AL, 01h
    JZ  IS_EVEN
IS_ODD:
    INC OddCount
    JMP END_CHECK

IS_EVEN:
    INC EvenCount

END_CHECK:
    NEWLINE
    JMP INPUT_LOOP

SKIP_INPUT:
    NEWLINE
    JMP INPUT_LOOP

DISPLAY_RESULTS:
    NEWLINE
    PRINT_STR lineDiv
    
    PRINT_STR msgEven
    MOV AL, EvenCount
    CALL PRINT_NUMBER
    NEWLINE

    PRINT_STR msgOdd
    MOV AL, OddCount
    CALL PRINT_NUMBER
    NEWLINE
    
    PRINT_STR lineDiv

    MOV AH, 4Ch
    INT 21h
MAIN ENDP

PRINT_NUMBER PROC
    XOR AH, AH
    MOV BL, 10
    DIV BL
    
    MOV BX, AX

    MOV DL, BL
    ADD DL, 30h
    MOV AH, 02h
    INT 21h

    MOV DL, BH
    ADD DL, 30h
    MOV AH, 02h
    INT 21h
    
    RET
PRINT_NUMBER ENDP

END MAIN