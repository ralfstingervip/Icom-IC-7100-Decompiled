; ============================================================================
; Function: Boot_Vec_008
; Address:  0x00000628 - 0x00000642 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000020 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_008:
  ; XREF IN: 0x00000020(Code_Near_Jump), 0x00000020(Data_Offset)
  00000628  01106DF0          stm.l   er0-er1, @-sp
  0000062C  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000634  01006F100020      mov.l   @(0x20:16,er1), er0
  0000063A  5D00              jsr     @er0
  0000063C  01106D71          ldm.l   @sp+, er0-er1
  00000640  5670              rte
