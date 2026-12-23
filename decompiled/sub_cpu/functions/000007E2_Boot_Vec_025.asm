; ============================================================================
; Function: Boot_Vec_025
; Address:  0x000007E2 - 0x000007FC (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000064 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_025:
  ; XREF IN: 0x00000064(Code_Near_Jump), 0x00000064(Data_Offset)
  000007E2  01106DF0          stm.l   er0-er1, @-sp
  000007E6  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  000007EE  01006F100064      mov.l   @(0x64:16,er1), er0
  000007F4  5D00              jsr     @er0
  000007F6  01106D71          ldm.l   @sp+, er0-er1
  000007FA  5670              rte
