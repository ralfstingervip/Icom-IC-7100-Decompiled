; ============================================================================
; Function: Boot_Vec_048
; Address:  0x00000A38 - 0x00000A52 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000C0 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_048:
  ; XREF IN: 0x000000C0(Code_Near_Jump), 0x000000C0(Data_Offset)
  00000A38  01106DF0          stm.l   er0-er1, @-sp
  00000A3C  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000A44  01006F1000C0      mov.l   @(0xC0:16,er1), er0
  00000A4A  5D00              jsr     @er0
  00000A4C  01106D71          ldm.l   @sp+, er0-er1
  00000A50  5670              rte
