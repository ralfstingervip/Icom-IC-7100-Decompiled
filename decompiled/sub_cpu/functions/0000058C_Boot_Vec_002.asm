; ============================================================================
; Function: Boot_Vec_002
; Address:  0x0000058C - 0x000005A6 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000008 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_002:
  ; XREF IN: 0x00000008(Code_Near_Jump), 0x00000008(Data_Offset)
  0000058C  01106DF0          stm.l   er0-er1, @-sp
  00000590  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000598  01006F110008      mov.l   @(8:16,er1), er1
  0000059E  5D10              jsr     @er1
  000005A0  01106D71          ldm.l   @sp+, er0-er1
  000005A4  5670              rte
