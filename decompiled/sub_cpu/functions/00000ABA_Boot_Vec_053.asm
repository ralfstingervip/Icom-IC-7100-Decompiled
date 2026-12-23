; ============================================================================
; Function: Boot_Vec_053
; Address:  0x00000ABA - 0x00000AD4 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000D4 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_053:
  ; XREF IN: 0x000000D4(Code_Near_Jump), 0x000000D4(Data_Offset)
  00000ABA  01106DF0          stm.l   er0-er1, @-sp
  00000ABE  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000AC6  01006F1000D4      mov.l   @(0xD4:16,er1), er0
  00000ACC  5D00              jsr     @er0
  00000ACE  01106D71          ldm.l   @sp+, er0-er1
  00000AD2  5670              rte
