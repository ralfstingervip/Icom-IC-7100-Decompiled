; ============================================================================
; Function: Boot_Vec_061
; Address:  0x00000B8A - 0x00000BA4 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000F4 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_061:
  ; XREF IN: 0x000000F4(Code_Near_Jump), 0x000000F4(Data_Offset)
  00000B8A  01106DF0          stm.l   er0-er1, @-sp
  00000B8E  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000B96  01006F1000F4      mov.l   @(0xF4:16,er1), er0
  00000B9C  5D00              jsr     @er0
  00000B9E  01106D71          ldm.l   @sp+, er0-er1
  00000BA2  5670              rte
