; ============================================================================
; Function: Boot_Vec_068
; Address:  0x00000C40 - 0x00000C5A (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000110 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_068:
  ; XREF IN: 0x00000110(Code_Near_Jump), 0x00000110(Data_Offset)
  00000C40  01106DF0          stm.l   er0-er1, @-sp
  00000C44  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000C4C  01006F100110      mov.l   @(0x110:16,er1), er0
  00000C52  5D00              jsr     @er0
  00000C54  01106D71          ldm.l   @sp+, er0-er1
  00000C58  5670              rte
