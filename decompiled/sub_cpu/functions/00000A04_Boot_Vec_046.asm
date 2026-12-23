; ============================================================================
; Function: Boot_Vec_046
; Address:  0x00000A04 - 0x00000A1E (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000B8 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_046:
  ; XREF IN: 0x000000B8(Code_Near_Jump), 0x000000B8(Data_Offset)
  00000A04  01106DF0          stm.l   er0-er1, @-sp
  00000A08  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000A10  01006F1000B8      mov.l   @(0xB8:16,er1), er0
  00000A16  5D00              jsr     @er0
  00000A18  01106D71          ldm.l   @sp+, er0-er1
  00000A1C  5670              rte
