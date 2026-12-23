; ============================================================================
; Function: Boot_Vec_029
; Address:  0x0000084A - 0x00000864 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000074 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_029:
  ; XREF IN: 0x00000074(Code_Near_Jump), 0x00000074(Data_Offset)
  0000084A  01106DF0          stm.l   er0-er1, @-sp
  0000084E  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000856  01006F100074      mov.l   @(0x74:16,er1), er0
  0000085C  5D00              jsr     @er0
  0000085E  01106D71          ldm.l   @sp+, er0-er1
  00000862  5670              rte
