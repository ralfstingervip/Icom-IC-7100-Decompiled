; ============================================================================
; Function: Boot_Vec_054
; Address:  0x00000AD4 - 0x00000AEE (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000D8 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_054:
  ; XREF IN: 0x000000D8(Code_Near_Jump), 0x000000D8(Data_Offset)
  00000AD4  01106DF0          stm.l   er0-er1, @-sp
  00000AD8  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000AE0  01006F1000D8      mov.l   @(0xD8:16,er1), er0
  00000AE6  5D00              jsr     @er0
  00000AE8  01106D71          ldm.l   @sp+, er0-er1
  00000AEC  5670              rte
