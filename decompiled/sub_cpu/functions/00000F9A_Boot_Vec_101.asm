; ============================================================================
; Function: Boot_Vec_101
; Address:  0x00000F9A - 0x00000FB4 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000194 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_101:
  ; XREF IN: 0x00000194(Code_Near_Jump), 0x00000194(Data_Offset)
  00000F9A  01106DF0          stm.l   er0-er1, @-sp
  00000F9E  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000FA6  01006F100194      mov.l   @(0x194:16,er1), er0
  00000FAC  5D00              jsr     @er0
  00000FAE  01106D71          ldm.l   @sp+, er0-er1
  00000FB2  5670              rte
