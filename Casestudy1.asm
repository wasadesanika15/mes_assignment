ORG 0000H

; ---------- Step 1: Create 100 = 10 × 10 ----------
MOV A,#10
MOV B,#10
MUL AB              ; A = 64H (100), B = 00H

; ---------- Step 2: Multiply 11 × 100 = 1100 ----------
MOV R0,A            ; Save 100
MOV A,#11
MOV B,R0
MUL AB              ; B:A = 044CH (1100)

; ---------- Step 3: Add 35 → 1135 ----------
ADD A,#35           ; Add to low byte
JNC SKIP
INC B               ; Handle carry

SKIP:
; Final result:
; B = 04H
; A = 6FH   → 1135 decimal

END