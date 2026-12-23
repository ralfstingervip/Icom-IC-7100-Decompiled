; ============================================================================
; Function: Boot_Vec_024
; Address:  0x000007C8 - 0x000007E2 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000060 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_024:
  ; XREF IN: 0x00000060(Code_Near_Jump), 0x00000060(Data_Offset)
  000007C8  01106DF0          stm.l   er0-er1, @-sp
  000007CC  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  000007D4  01006F100060      mov.l   @(0x60:16,er1), er0
  000007DA  5D00              jsr     @er0
  000007DC  01106D71          ldm.l   @sp+, er0-er1
  000007E0  5670              rte
