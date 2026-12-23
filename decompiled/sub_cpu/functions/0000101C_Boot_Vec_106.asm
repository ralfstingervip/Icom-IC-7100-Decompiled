; ============================================================================
; Function: Boot_Vec_106
; Address:  0x0000101C - 0x00001036 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000001A8 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_106:
  ; XREF IN: 0x000001A8(Code_Near_Jump), 0x000001A8(Data_Offset)
  0000101C  01106DF0          stm.l   er0-er1, @-sp
  00001020  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00001028  01006F1001A8      mov.l   @(0x1A8:16,er1), er0
  0000102E  5D00              jsr     @er0
  00001030  01106D71          ldm.l   @sp+, er0-er1
  00001034  5670              rte
