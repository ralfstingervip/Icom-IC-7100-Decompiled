; ============================================================================
; Function: Boot_Vec_044
; Address:  0x000009D0 - 0x000009EA (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000B0 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_044:
  ; XREF IN: 0x000000B0(Code_Near_Jump), 0x000000B0(Data_Offset)
  000009D0  01106DF0          stm.l   er0-er1, @-sp
  000009D4  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  000009DC  01006F1000B0      mov.l   @(0xB0:16,er1), er0
  000009E2  5D00              jsr     @er0
  000009E4  01106D71          ldm.l   @sp+, er0-er1
  000009E8  5670              rte
