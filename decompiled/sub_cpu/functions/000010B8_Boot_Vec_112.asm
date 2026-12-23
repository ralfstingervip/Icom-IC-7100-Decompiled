; ============================================================================
; Function: Boot_Vec_112
; Address:  0x000010B8 - 0x000010D2 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000001C0 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_112:
  ; XREF IN: 0x000001C0(Code_Near_Jump), 0x000001C0(Data_Offset)
  000010B8  01106DF0          stm.l   er0-er1, @-sp
  000010BC  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  000010C4  01006F1001C0      mov.l   @(0x1C0:16,er1), er0
  000010CA  5D00              jsr     @er0
  000010CC  01106D71          ldm.l   @sp+, er0-er1
  000010D0  5670              rte
