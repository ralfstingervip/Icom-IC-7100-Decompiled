; ============================================================================
; Function: Boot_Vec_065
; Address:  0x00000BF2 - 0x00000C0C (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000104 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_065:
  ; XREF IN: 0x00000104(Code_Near_Jump), 0x00000104(Data_Offset)
  00000BF2  01106DF0          stm.l   er0-er1, @-sp
  00000BF6  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000BFE  01006F100104      mov.l   @(0x104:16,er1), er0
  00000C04  5D00              jsr     @er0
  00000C06  01106D71          ldm.l   @sp+, er0-er1
  00000C0A  5670              rte
