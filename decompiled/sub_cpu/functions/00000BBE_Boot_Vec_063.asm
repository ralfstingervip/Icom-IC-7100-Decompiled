; ============================================================================
; Function: Boot_Vec_063
; Address:  0x00000BBE - 0x00000BD8 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000FC (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_063:
  ; XREF IN: 0x000000FC(Code_Near_Jump), 0x000000FC(Data_Offset)
  00000BBE  01106DF0          stm.l   er0-er1, @-sp
  00000BC2  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000BCA  01006F1000FC      mov.l   @(0xFC:16,er1), er0
  00000BD0  5D00              jsr     @er0
  00000BD2  01106D71          ldm.l   @sp+, er0-er1
  00000BD6  5670              rte
