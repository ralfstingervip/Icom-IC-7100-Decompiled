; ============================================================================
; Function: Boot_Vec_074
; Address:  0x00000CDC - 0x00000CF6 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000128 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_074:
  ; XREF IN: 0x00000128(Code_Near_Jump), 0x00000128(Data_Offset)
  00000CDC  01106DF0          stm.l   er0-er1, @-sp
  00000CE0  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000CE8  01006F100128      mov.l   @(0x128:16,er1), er0
  00000CEE  5D00              jsr     @er0
  00000CF0  01106D71          ldm.l   @sp+, er0-er1
  00000CF4  5670              rte
