
ORG 0000H

; -------- Make 24 --------

CLR A              ; A = 00H

; Make digit 2 in upper nibble
ORL A,#20H         ; A = 20H

; Make digit 4 in lower nibble
ORL A,#04H         ; A = 24H

MOV R1,A           ; Save "24" in R1


; -------- Make 39 --------

CLR A              ; A = 00H

; Make digit 3 in upper nibble
ORL A,#30H         ; A = 30H

; Ensure lower nibble clean
ANL A,#0F0H        ; Mask lower nibble

; Make digit 9 in lower nibble
ORL A,#09H         ; A = 39H

; Final result:
; R1 = 24H
; A  = 39H   → represents 2439

END