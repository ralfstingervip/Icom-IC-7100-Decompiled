; ============================================================================
; Function: Boot_Vec_038
; Address:  0x00000934 - 0x0000094E (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000098 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_038:
  ; XREF IN: 0x00000098(Code_Near_Jump), 0x00000098(Data_Offset)
  00000934  01106DF0          stm.l   er0-er1, @-sp
  00000938  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000940  01006F100098      mov.l   @(0x98:16,er1), er0
  00000946  5D00              jsr     @er0
  00000948  01106D71          ldm.l   @sp+, er0-er1
  0000094C  5670              rte
