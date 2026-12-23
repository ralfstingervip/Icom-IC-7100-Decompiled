; ============================================================================
; Function: Boot_Vec_064
; Address:  0x00000BD8 - 0x00000BF2 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000100 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_064:
  ; XREF IN: 0x00000100(Code_Near_Jump), 0x00000100(Data_Offset)
  00000BD8  01106DF0          stm.l   er0-er1, @-sp
  00000BDC  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000BE4  01006F100100      mov.l   @(0x100:16,er1), er0
  00000BEA  5D00              jsr     @er0
  00000BEC  01106D71          ldm.l   @sp+, er0-er1
  00000BF0  5670              rte
