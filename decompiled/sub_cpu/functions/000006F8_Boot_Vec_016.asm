; ============================================================================
; Function: Boot_Vec_016
; Address:  0x000006F8 - 0x00000712 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000040 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_016:
  ; XREF IN: 0x00000040(Code_Near_Jump), 0x00000040(Data_Offset)
  000006F8  01106DF0          stm.l   er0-er1, @-sp
  000006FC  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000704  01006F100040      mov.l   @(0x40:16,er1), er0
  0000070A  5D00              jsr     @er0
  0000070C  01106D71          ldm.l   @sp+, er0-er1
  00000710  5670              rte
