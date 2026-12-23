; ============================================================================
; Function: Boot_Vec_028
; Address:  0x00000830 - 0x0000084A (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000070 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_028:
  ; XREF IN: 0x00000070(Code_Near_Jump), 0x00000070(Data_Offset)
  00000830  01106DF0          stm.l   er0-er1, @-sp
  00000834  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  0000083C  01006F100070      mov.l   @(0x70:16,er1), er0
  00000842  5D00              jsr     @er0
  00000844  01106D71          ldm.l   @sp+, er0-er1
  00000848  5670              rte
