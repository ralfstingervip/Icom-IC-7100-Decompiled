; ============================================================================
; Function: Boot_Vec_051
; Address:  0x00000A86 - 0x00000AA0 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000CC (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_051:
  ; XREF IN: 0x000000CC(Code_Near_Jump), 0x000000CC(Data_Offset)
  00000A86  01106DF0          stm.l   er0-er1, @-sp
  00000A8A  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000A92  01006F1000CC      mov.l   @(0xCC:16,er1), er0
  00000A98  5D00              jsr     @er0
  00000A9A  01106D71          ldm.l   @sp+, er0-er1
  00000A9E  5670              rte
