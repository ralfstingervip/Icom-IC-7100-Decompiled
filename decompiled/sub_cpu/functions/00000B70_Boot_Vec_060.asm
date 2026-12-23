; ============================================================================
; Function: Boot_Vec_060
; Address:  0x00000B70 - 0x00000B8A (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000F0 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_060:
  ; XREF IN: 0x000000F0(Code_Near_Jump), 0x000000F0(Data_Offset)
  00000B70  01106DF0          stm.l   er0-er1, @-sp
  00000B74  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000B7C  01006F1000F0      mov.l   @(0xF0:16,er1), er0
  00000B82  5D00              jsr     @er0
  00000B84  01106D71          ldm.l   @sp+, er0-er1
  00000B88  5670              rte
