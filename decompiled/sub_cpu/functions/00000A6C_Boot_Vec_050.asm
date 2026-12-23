; ============================================================================
; Function: Boot_Vec_050
; Address:  0x00000A6C - 0x00000A86 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000C8 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_050:
  ; XREF IN: 0x000000C8(Code_Near_Jump), 0x000000C8(Data_Offset)
  00000A6C  01106DF0          stm.l   er0-er1, @-sp
  00000A70  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000A78  01006F1000C8      mov.l   @(0xC8:16,er1), er0
  00000A7E  5D00              jsr     @er0
  00000A80  01106D71          ldm.l   @sp+, er0-er1
  00000A84  5670              rte
