; ============================================================================
; Function: Boot_Vec_041
; Address:  0x00000982 - 0x0000099C (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000A4 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_041:
  ; XREF IN: 0x000000A4(Code_Near_Jump), 0x000000A4(Data_Offset)
  00000982  01106DF0          stm.l   er0-er1, @-sp
  00000986  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  0000098E  01006F1000A4      mov.l   @(0xA4:16,er1), er0
  00000994  5D00              jsr     @er0
  00000996  01106D71          ldm.l   @sp+, er0-er1
  0000099A  5670              rte
