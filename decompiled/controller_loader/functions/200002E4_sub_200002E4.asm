; ============================================================================
; Function: sub_200002E4
; Address:  0x200002E4 - 0x200002F2 (size=14 bytes, chunks=1)
; Callers (2):
;   <- 0x2000001C (sub_2000000C) [Code_Near_Call]
;   <- 0x2000006C (sub_20000064) [Code_Near_Call]
; ============================================================================

sub_200002E4:
  ; XREF IN: 0x2000001C(Code_Near_Call), 0x2000006C(Code_Near_Call)
  200002E4  0022              MOVS    R2, #0
  200002E6  0088              LDRH    R0, [R0]
  200002E8  0842              TST     R0, R1
  200002EA  18BF              IT NE
  200002EC  0122              MOVNE   R2, #1
  200002EE  1046              MOV     R0, R2
  200002F0  7047              BX      LR
