; ============================================================================
; Function: Boot_Vec_047
; Address:  0x00000A1E - 0x00000A38 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000BC (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_047:
  ; XREF IN: 0x000000BC(Code_Near_Jump), 0x000000BC(Data_Offset)
  00000A1E  01106DF0          stm.l   er0-er1, @-sp
  00000A22  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000A2A  01006F1000BC      mov.l   @(0xBC:16,er1), er0
  00000A30  5D00              jsr     @er0
  00000A32  01106D71          ldm.l   @sp+, er0-er1
  00000A36  5670              rte
