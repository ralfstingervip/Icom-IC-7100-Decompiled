; ============================================================================
; Function: Boot_Vec_059
; Address:  0x00000B56 - 0x00000B70 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000EC (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_059:
  ; XREF IN: 0x000000EC(Code_Near_Jump), 0x000000EC(Data_Offset)
  00000B56  01106DF0          stm.l   er0-er1, @-sp
  00000B5A  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000B62  01006F1000EC      mov.l   @(0xEC:16,er1), er0
  00000B68  5D00              jsr     @er0
  00000B6A  01106D71          ldm.l   @sp+, er0-er1
  00000B6E  5670              rte
