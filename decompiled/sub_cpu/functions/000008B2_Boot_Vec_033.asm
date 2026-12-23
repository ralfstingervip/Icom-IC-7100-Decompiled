; ============================================================================
; Function: Boot_Vec_033
; Address:  0x000008B2 - 0x000008CC (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000084 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_033:
  ; XREF IN: 0x00000084(Code_Near_Jump), 0x00000084(Data_Offset)
  000008B2  01106DF0          stm.l   er0-er1, @-sp
  000008B6  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  000008BE  01006F100084      mov.l   @(0x84:16,er1), er0
  000008C4  5D00              jsr     @er0
  000008C6  01106D71          ldm.l   @sp+, er0-er1
  000008CA  5670              rte
