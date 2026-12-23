; ============================================================================
; Function: Boot_Vec_009
; Address:  0x00000642 - 0x0000065C (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000024 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_009:
  ; XREF IN: 0x00000024(Code_Near_Jump), 0x00000024(Data_Offset)
  00000642  01106DF0          stm.l   er0-er1, @-sp
  00000646  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  0000064E  01006F100024      mov.l   @(0x24:16,er1), er0
  00000654  5D00              jsr     @er0
  00000656  01106D71          ldm.l   @sp+, er0-er1
  0000065A  5670              rte
