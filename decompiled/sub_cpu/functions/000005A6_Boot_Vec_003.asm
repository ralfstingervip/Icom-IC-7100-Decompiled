; ============================================================================
; Function: Boot_Vec_003
; Address:  0x000005A6 - 0x000005C0 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0000000C (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_003:
  ; XREF IN: 0x0000000C(Code_Near_Jump), 0x0000000C(Data_Offset)
  000005A6  01106DF0          stm.l   er0-er1, @-sp
  000005AA  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  000005B2  01006F10000C      mov.l   @(0xC:16,er1), er0
  000005B8  5D00              jsr     @er0
  000005BA  01106D71          ldm.l   @sp+, er0-er1
  000005BE  5670              rte
