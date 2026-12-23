; ============================================================================
; Function: Boot_Vec_043
; Address:  0x000009B6 - 0x000009D0 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000AC (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_043:
  ; XREF IN: 0x000000AC(Code_Near_Jump), 0x000000AC(Data_Offset)
  000009B6  01106DF0          stm.l   er0-er1, @-sp
  000009BA  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  000009C2  01006F1000AC      mov.l   @(0xAC:16,er1), er0
  000009C8  5D00              jsr     @er0
  000009CA  01106D71          ldm.l   @sp+, er0-er1
  000009CE  5670              rte
