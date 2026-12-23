; ============================================================================
; Function: Boot_Vec_058
; Address:  0x00000B3C - 0x00000B56 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000E8 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_058:
  ; XREF IN: 0x000000E8(Code_Near_Jump), 0x000000E8(Data_Offset)
  00000B3C  01106DF0          stm.l   er0-er1, @-sp
  00000B40  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000B48  01006F1000E8      mov.l   @(0xE8:16,er1), er0
  00000B4E  5D00              jsr     @er0
  00000B50  01106D71          ldm.l   @sp+, er0-er1
  00000B54  5670              rte
