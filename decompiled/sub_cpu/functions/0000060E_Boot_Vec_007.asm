; ============================================================================
; Function: Boot_Vec_007
; Address:  0x0000060E - 0x00000628 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0000001C (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_007:
  ; XREF IN: 0x0000001C(Code_Near_Jump), 0x0000001C(Data_Offset)
  0000060E  01106DF0          stm.l   er0-er1, @-sp
  00000612  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  0000061A  01006F10001C      mov.l   @(0x1C:16,er1), er0
  00000620  5D00              jsr     @er0
  00000622  01106D71          ldm.l   @sp+, er0-er1
  00000626  5670              rte
