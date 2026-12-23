; ============================================================================
; Function: Boot_Vec_055
; Address:  0x00000AEE - 0x00000B08 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000DC (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_055:
  ; XREF IN: 0x000000DC(Code_Near_Jump), 0x000000DC(Data_Offset)
  00000AEE  01106DF0          stm.l   er0-er1, @-sp
  00000AF2  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000AFA  01006F1000DC      mov.l   @(0xDC:16,er1), er0
  00000B00  5D00              jsr     @er0
  00000B02  01106D71          ldm.l   @sp+, er0-er1
  00000B06  5670              rte
