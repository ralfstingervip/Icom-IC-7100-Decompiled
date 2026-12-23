; ============================================================================
; Function: Boot_Vec_102
; Address:  0x00000FB4 - 0x00000FCE (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000198 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_102:
  ; XREF IN: 0x00000198(Code_Near_Jump), 0x00000198(Data_Offset)
  00000FB4  01106DF0          stm.l   er0-er1, @-sp
  00000FB8  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000FC0  01006F100198      mov.l   @(0x198:16,er1), er0
  00000FC6  5D00              jsr     @er0
  00000FC8  01106D71          ldm.l   @sp+, er0-er1
  00000FCC  5670              rte
