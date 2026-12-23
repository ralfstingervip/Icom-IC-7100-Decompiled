; ============================================================================
; Function: Boot_Vec_037
; Address:  0x0000091A - 0x00000934 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000094 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_037:
  ; XREF IN: 0x00000094(Code_Near_Jump), 0x00000094(Data_Offset)
  0000091A  01106DF0          stm.l   er0-er1, @-sp
  0000091E  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000926  01006F100094      mov.l   @(0x94:16,er1), er0
  0000092C  5D00              jsr     @er0
  0000092E  01106D71          ldm.l   @sp+, er0-er1
  00000932  5670              rte
