; ============================================================================
; Function: sub_8030614
; Address:  0x08030614 - 0x08030646 (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0x0803064A (sub_8030648) [Code_Near_Jump]
; ============================================================================

sub_8030614:
  ; XREF IN: 0x0803064A(Code_Near_Jump)
  08030614  00B5              PUSH    {LR}
  08030616  00BF              NOP
  08030618  1300              MOVS    R3, R2
  0803061A  9646              MOV     LR, R2
  0803061C  9446              MOV     R12, R2
loc_803061E:
  ; XREF IN: 0x08030626(Code_Near_Jump)
  0803061E  1039              SUBS    R1, #0x10
  08030620  28BF              IT CS
  08030622  A0E80C50          STMCS.W R0!, {R2,R3,R12,LR}
  08030626  FAD8              BHI     loc_803061E  ; XREF OUT: 0x0803061E:loc_803061E
  08030628  5FEA417C          MOVS.W  R12, R1,LSL#29
  0803062C  28BF              IT CS
  0803062E  0CC0              STMCS   R0!, {R2,R3}
  08030630  48BF              IT MI
  08030632  40F8042B          STRMI.W R2, [R0],#4
  08030636  C907              LSLS    R1, R1, #0x1F
  08030638  28BF              IT CS
  0803063A  20F8022B          STRHCS.W R2, [R0],#2
  0803063E  48BF              IT MI
  08030640  00F8012B          STRBMI.W R2, [R0],#1
  08030644  00BD              POP     {PC}
