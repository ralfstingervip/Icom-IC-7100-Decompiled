; ============================================================================
; Function: Boot_Vec_022
; Address:  0x00000794 - 0x000007AE (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000058 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_022:
  ; XREF IN: 0x00000058(Code_Near_Jump), 0x00000058(Data_Offset)
  00000794  01106DF0          stm.l   er0-er1, @-sp
  00000798  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  000007A0  01006F100058      mov.l   @(0x58:16,er1), er0
  000007A6  5D00              jsr     @er0
  000007A8  01106D71          ldm.l   @sp+, er0-er1
  000007AC  5670              rte
