; ============================================================================
; Function: Boot_Vec_014
; Address:  0x000006C4 - 0x000006DE (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000038 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_014:
  ; XREF IN: 0x00000038(Code_Near_Jump), 0x00000038(Data_Offset)
  000006C4  01106DF0          stm.l   er0-er1, @-sp
  000006C8  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  000006D0  01006F100038      mov.l   @(0x38:16,er1), er0
  000006D6  5D00              jsr     @er0
  000006D8  01106D71          ldm.l   @sp+, er0-er1
  000006DC  5670              rte
