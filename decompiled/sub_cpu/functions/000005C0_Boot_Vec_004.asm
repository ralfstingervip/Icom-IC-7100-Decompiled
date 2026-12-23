; ============================================================================
; Function: Boot_Vec_004
; Address:  0x000005C0 - 0x000005DA (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000010 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_004:
  ; XREF IN: 0x00000010(Code_Near_Jump), 0x00000010(Data_Offset)
  000005C0  01106DF0          stm.l   er0-er1, @-sp
  000005C4  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  000005CC  01006F100010      mov.l   @(0x10:16,er1), er0
  000005D2  5D00              jsr     @er0
  000005D4  01106D71          ldm.l   @sp+, er0-er1
  000005D8  5670              rte
