; ============================================================================
; Function: Boot_Vec_039
; Address:  0x0000094E - 0x00000968 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0000009C (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_039:
  ; XREF IN: 0x0000009C(Code_Near_Jump), 0x0000009C(Data_Offset)
  0000094E  01106DF0          stm.l   er0-er1, @-sp
  00000952  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  0000095A  01006F10009C      mov.l   @(0x9C:16,er1), er0
  00000960  5D00              jsr     @er0
  00000962  01106D71          ldm.l   @sp+, er0-er1
  00000966  5670              rte
