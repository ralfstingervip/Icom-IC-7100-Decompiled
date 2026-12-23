; ============================================================================
; Function: Boot_Vec_111
; Address:  0x0000109E - 0x000010B8 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000001BC (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_111:
  ; XREF IN: 0x000001BC(Code_Near_Jump), 0x000001BC(Data_Offset)
  0000109E  01106DF0          stm.l   er0-er1, @-sp
  000010A2  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  000010AA  01006F1001BC      mov.l   @(0x1BC:16,er1), er0
  000010B0  5D00              jsr     @er0
  000010B2  01106D71          ldm.l   @sp+, er0-er1
  000010B6  5670              rte
