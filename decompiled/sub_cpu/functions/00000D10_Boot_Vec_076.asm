; ============================================================================
; Function: Boot_Vec_076
; Address:  0x00000D10 - 0x00000D2A (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000130 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_076:
  ; XREF IN: 0x00000130(Code_Near_Jump), 0x00000130(Data_Offset)
  00000D10  01106DF0          stm.l   er0-er1, @-sp
  00000D14  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000D1C  01006F100130      mov.l   @(0x130:16,er1), er0
  00000D22  5D00              jsr     @er0
  00000D24  01106D71          ldm.l   @sp+, er0-er1
  00000D28  5670              rte
