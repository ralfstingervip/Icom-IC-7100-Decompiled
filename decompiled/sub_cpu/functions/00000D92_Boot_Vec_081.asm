; ============================================================================
; Function: Boot_Vec_081
; Address:  0x00000D92 - 0x00000DAC (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000144 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_081:
  ; XREF IN: 0x00000144(Code_Near_Jump), 0x00000144(Data_Offset)
  00000D92  01106DF0          stm.l   er0-er1, @-sp
  00000D96  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000D9E  01006F100144      mov.l   @(0x144:16,er1), er0
  00000DA4  5D00              jsr     @er0
  00000DA6  01106D71          ldm.l   @sp+, er0-er1
  00000DAA  5670              rte
