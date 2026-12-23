; ============================================================================
; Function: Boot_Vec_005
; Address:  0x000005DA - 0x000005F4 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000014 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_005:
  ; XREF IN: 0x00000014(Code_Near_Jump), 0x00000014(Data_Offset)
  000005DA  01106DF0          stm.l   er0-er1, @-sp
  000005DE  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  000005E6  01006F100014      mov.l   @(0x14:16,er1), er0
  000005EC  5D00              jsr     @er0
  000005EE  01106D71          ldm.l   @sp+, er0-er1
  000005F2  5670              rte
