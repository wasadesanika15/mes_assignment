ORG 0000H

; -------- Initialize test data (change for each case) --------
; Example values (modify for simulation)
MOV 50H,#05H     ; A
MOV 51H,#03H     ; B

; -------- Load values --------
MOV R0,50H        ; R0 = A
MOV R1,51H        ; R1 = B

CHECK:
; ---- Test A ----
MOV A,R0
JZ A_ZERO         ; If A == 0

; ---- Test B ----
MOV A,R1
JZ B_ZERO         ; If B == 0

; ---- Decrement both ----
DEC R0
DEC R1

; ---- Force loop ----
MOV A,#01H
JNZ CHECK

; -------- A reached zero first --------
A_ZERO:
MOV A,R1
JZ EQUAL          ; If B also zero → equal

; A < B
MOV 52H,#0FFH
SJMP DONE

; -------- B reached zero first --------
B_ZERO:
MOV 52H,#01H      ; A > B
SJMP DONE

; -------- Equal --------
EQUAL:
MOV 52H,#00H

DONE:
END