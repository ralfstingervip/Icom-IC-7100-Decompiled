; ============================================================================
; Function: Boot_Vec_103
; Address:  0x00000FCE - 0x00000FE8 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0000019C (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_103:
  ; XREF IN: 0x0000019C(Code_Near_Jump), 0x0000019C(Data_Offset)
  00000FCE  01106DF0          stm.l   er0-er1, @-sp
  00000FD2  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000FDA  01006F10019C      mov.l   @(0x19C:16,er1), er0
  00000FE0  5D00              jsr     @er0
  00000FE2  01106D71          ldm.l   @sp+, er0-er1
  00000FE6  5670              rte
