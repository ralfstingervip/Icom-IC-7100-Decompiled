; ============================================================================
; Function: Boot_Vec_020
; Address:  0x00000760 - 0x0000077A (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000050 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_020:
  ; XREF IN: 0x00000050(Code_Near_Jump), 0x00000050(Data_Offset)
  00000760  01106DF0          stm.l   er0-er1, @-sp
  00000764  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  0000076C  01006F100050      mov.l   @(0x50:16,er1), er0
  00000772  5D00              jsr     @er0
  00000774  01106D71          ldm.l   @sp+, er0-er1
  00000778  5670              rte
