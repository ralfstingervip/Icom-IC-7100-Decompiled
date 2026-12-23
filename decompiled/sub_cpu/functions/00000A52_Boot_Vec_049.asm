; ============================================================================
; Function: Boot_Vec_049
; Address:  0x00000A52 - 0x00000A6C (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000C4 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_049:
  ; XREF IN: 0x000000C4(Code_Near_Jump), 0x000000C4(Data_Offset)
  00000A52  01106DF0          stm.l   er0-er1, @-sp
  00000A56  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000A5E  01006F1000C4      mov.l   @(0xC4:16,er1), er0
  00000A64  5D00              jsr     @er0
  00000A66  01106D71          ldm.l   @sp+, er0-er1
  00000A6A  5670              rte
