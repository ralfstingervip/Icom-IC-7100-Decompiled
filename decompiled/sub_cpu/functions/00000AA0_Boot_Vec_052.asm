; ============================================================================
; Function: Boot_Vec_052
; Address:  0x00000AA0 - 0x00000ABA (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000D0 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_052:
  ; XREF IN: 0x000000D0(Code_Near_Jump), 0x000000D0(Data_Offset)
  00000AA0  01106DF0          stm.l   er0-er1, @-sp
  00000AA4  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000AAC  01006F1000D0      mov.l   @(0xD0:16,er1), er0
  00000AB2  5D00              jsr     @er0
  00000AB4  01106D71          ldm.l   @sp+, er0-er1
  00000AB8  5670              rte
