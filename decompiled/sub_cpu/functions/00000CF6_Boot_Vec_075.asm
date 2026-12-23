; ============================================================================
; Function: Boot_Vec_075
; Address:  0x00000CF6 - 0x00000D10 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0000012C (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_075:
  ; XREF IN: 0x0000012C(Code_Near_Jump), 0x0000012C(Data_Offset)
  00000CF6  01106DF0          stm.l   er0-er1, @-sp
  00000CFA  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000D02  01006F10012C      mov.l   @(0x12C:16,er1), er0
  00000D08  5D00              jsr     @er0
  00000D0A  01106D71          ldm.l   @sp+, er0-er1
  00000D0E  5670              rte
