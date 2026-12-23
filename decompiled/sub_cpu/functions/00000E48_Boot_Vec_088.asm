; ============================================================================
; Function: Boot_Vec_088
; Address:  0x00000E48 - 0x00000E62 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000160 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_088:
  ; XREF IN: 0x00000160(Code_Near_Jump), 0x00000160(Data_Offset)
  00000E48  01106DF0          stm.l   er0-er1, @-sp
  00000E4C  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000E54  01006F100160      mov.l   @(0x160:16,er1), er0
  00000E5A  5D00              jsr     @er0
  00000E5C  01106D71          ldm.l   @sp+, er0-er1
  00000E60  5670              rte
