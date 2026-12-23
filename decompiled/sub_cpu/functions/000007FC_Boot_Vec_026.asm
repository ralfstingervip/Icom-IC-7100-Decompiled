; ============================================================================
; Function: Boot_Vec_026
; Address:  0x000007FC - 0x00000816 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000068 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_026:
  ; XREF IN: 0x00000068(Code_Near_Jump), 0x00000068(Data_Offset)
  000007FC  01106DF0          stm.l   er0-er1, @-sp
  00000800  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000808  01006F100068      mov.l   @(0x68:16,er1), er0
  0000080E  5D00              jsr     @er0
  00000810  01106D71          ldm.l   @sp+, er0-er1
  00000814  5670              rte
