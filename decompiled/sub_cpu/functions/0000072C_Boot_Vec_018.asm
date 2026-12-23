; ============================================================================
; Function: Boot_Vec_018
; Address:  0x0000072C - 0x00000746 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000048 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_018:
  ; XREF IN: 0x00000048(Code_Near_Jump), 0x00000048(Data_Offset)
  0000072C  01106DF0          stm.l   er0-er1, @-sp
  00000730  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000738  01006F100048      mov.l   @(0x48:16,er1), er0
  0000073E  5D00              jsr     @er0
  00000740  01106D71          ldm.l   @sp+, er0-er1
  00000744  5670              rte
