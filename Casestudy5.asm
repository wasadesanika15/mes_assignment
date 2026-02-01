ORG 0000H

MOV R0,#40H        ; Read pointer (start of range)
MOV R1,#40H        ; Write pointer (start of compacted data)
MOV R2,#20H        ; 32 bytes to scan (40H–5FH)

; -------- SCAN AND COMPACT --------
SCAN:
    MOV A,@R0              ; Read byte using indirect addressing
    CJNE A,#0FFH,VALID     ; Check for FFH
    SJMP NEXT              ; Skip if FFH

VALID:
    MOV @R1,A              ; Copy valid data
    INC R1                 ; Advance write pointer

NEXT:
    INC R0                 ; Advance read pointer
    DJNZ R2,SCAN           ; Repeat for all 32 bytes

; -------- FILL UNUSED MEMORY WITH 00H --------
FILL:
    MOV A,R1
    CJNE A,#60H,ZERO
    SJMP DONE

ZERO:
    MOV @R1,#00H
    INC R1
    SJMP FILL

DONE:
END