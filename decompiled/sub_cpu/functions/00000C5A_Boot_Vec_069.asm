; ============================================================================
; Function: Boot_Vec_069
; Address:  0x00000C5A - 0x00000C74 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000114 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_069:
  ; XREF IN: 0x00000114(Code_Near_Jump), 0x00000114(Data_Offset)
  00000C5A  01106DF0          stm.l   er0-er1, @-sp
  00000C5E  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000C66  01006F100114      mov.l   @(0x114:16,er1), er0
  00000C6C  5D00              jsr     @er0
  00000C6E  01106D71          ldm.l   @sp+, er0-er1
  00000C72  5670              rte
