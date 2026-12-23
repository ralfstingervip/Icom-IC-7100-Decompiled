; ============================================================================
; Function: Boot_Vec_072
; Address:  0x00000CA8 - 0x00000CC2 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000120 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_072:
  ; XREF IN: 0x00000120(Code_Near_Jump), 0x00000120(Data_Offset)
  00000CA8  01106DF0          stm.l   er0-er1, @-sp
  00000CAC  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000CB4  01006F100120      mov.l   @(0x120:16,er1), er0
  00000CBA  5D00              jsr     @er0
  00000CBC  01106D71          ldm.l   @sp+, er0-er1
  00000CC0  5670              rte
