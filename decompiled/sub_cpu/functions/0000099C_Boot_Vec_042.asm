; ============================================================================
; Function: Boot_Vec_042
; Address:  0x0000099C - 0x000009B6 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000A8 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_042:
  ; XREF IN: 0x000000A8(Code_Near_Jump), 0x000000A8(Data_Offset)
  0000099C  01106DF0          stm.l   er0-er1, @-sp
  000009A0  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  000009A8  01006F1000A8      mov.l   @(0xA8:16,er1), er0
  000009AE  5D00              jsr     @er0
  000009B0  01106D71          ldm.l   @sp+, er0-er1
  000009B4  5670              rte
