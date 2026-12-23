; ============================================================================
; Function: Boot_Vec_110
; Address:  0x00001084 - 0x0000109E (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000001B8 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_110:
  ; XREF IN: 0x000001B8(Code_Near_Jump), 0x000001B8(Data_Offset)
  00001084  01106DF0          stm.l   er0-er1, @-sp
  00001088  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00001090  01006F1001B8      mov.l   @(0x1B8:16,er1), er0
  00001096  5D00              jsr     @er0
  00001098  01106D71          ldm.l   @sp+, er0-er1
  0000109C  5670              rte
