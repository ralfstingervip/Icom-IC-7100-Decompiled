; ============================================================================
; Function: Boot_Vec_034
; Address:  0x000008CC - 0x000008E6 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000088 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_034:
  ; XREF IN: 0x00000088(Code_Near_Jump), 0x00000088(Data_Offset)
  000008CC  01106DF0          stm.l   er0-er1, @-sp
  000008D0  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  000008D8  01006F100088      mov.l   @(0x88:16,er1), er0
  000008DE  5D00              jsr     @er0
  000008E0  01106D71          ldm.l   @sp+, er0-er1
  000008E4  5670              rte
