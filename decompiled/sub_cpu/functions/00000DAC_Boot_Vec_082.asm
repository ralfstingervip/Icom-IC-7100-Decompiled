; ============================================================================
; Function: Boot_Vec_082
; Address:  0x00000DAC - 0x00000DC6 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000148 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_082:
  ; XREF IN: 0x00000148(Code_Near_Jump), 0x00000148(Data_Offset)
  00000DAC  01106DF0          stm.l   er0-er1, @-sp
  00000DB0  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000DB8  01006F100148      mov.l   @(0x148:16,er1), er0
  00000DBE  5D00              jsr     @er0
  00000DC0  01106D71          ldm.l   @sp+, er0-er1
  00000DC4  5670              rte
