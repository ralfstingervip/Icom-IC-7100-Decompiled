; ============================================================================
; Function: sub_80334FA
; Address:  0x080334FA - 0x0803350C (size=18 bytes, chunks=1)
; Callers (2):
;   <- 0x080334C4 (sub_8033490) [Code_Near_Call]
;   <- 0x080334E6 (sub_8033490) [Code_Near_Call]
; ============================================================================

sub_80334FA:
  ; XREF IN: 0x080334C4(Code_Near_Call), 0x080334E6(Code_Near_Call)
  080334FA  7A69              LDR     R2, [R7,#0x14]
  080334FC  52F82420          LDR.W   R2, [R2,R4,LSL#2]
  08033500  92F806C0          LDRB.W  R12, [R2,#6]
  08033504  0CF0080C          AND.W   R12, R12, #8
  08033508  B445              CMP     R12, R6
  0803350A  7047              BX      LR
