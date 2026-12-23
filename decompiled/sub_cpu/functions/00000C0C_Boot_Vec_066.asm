; ============================================================================
; Function: Boot_Vec_066
; Address:  0x00000C0C - 0x00000C26 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000108 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_066:
  ; XREF IN: 0x00000108(Code_Near_Jump), 0x00000108(Data_Offset)
  00000C0C  01106DF0          stm.l   er0-er1, @-sp
  00000C10  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000C18  01006F100108      mov.l   @(0x108:16,er1), er0
  00000C1E  5D00              jsr     @er0
  00000C20  01106D71          ldm.l   @sp+, er0-er1
  00000C24  5670              rte
