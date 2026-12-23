; ============================================================================
; Function: Boot_Vec_077
; Address:  0x00000D2A - 0x00000D44 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000134 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_077:
  ; XREF IN: 0x00000134(Code_Near_Jump), 0x00000134(Data_Offset)
  00000D2A  01106DF0          stm.l   er0-er1, @-sp
  00000D2E  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000D36  01006F100134      mov.l   @(0x134:16,er1), er0
  00000D3C  5D00              jsr     @er0
  00000D3E  01106D71          ldm.l   @sp+, er0-er1
  00000D42  5670              rte
