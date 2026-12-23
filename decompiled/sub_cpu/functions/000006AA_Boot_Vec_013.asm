; ============================================================================
; Function: Boot_Vec_013
; Address:  0x000006AA - 0x000006C4 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000034 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_013:
  ; XREF IN: 0x00000034(Code_Near_Jump), 0x00000034(Data_Offset)
  000006AA  01106DF0          stm.l   er0-er1, @-sp
  000006AE  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  000006B6  01006F100034      mov.l   @(0x34:16,er1), er0
  000006BC  5D00              jsr     @er0
  000006BE  01106D71          ldm.l   @sp+, er0-er1
  000006C2  5670              rte
