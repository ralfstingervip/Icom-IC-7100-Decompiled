; ============================================================================
; Function: Boot_Vec_080
; Address:  0x00000D78 - 0x00000D92 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000140 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_080:
  ; XREF IN: 0x00000140(Code_Near_Jump), 0x00000140(Data_Offset)
  00000D78  01106DF0          stm.l   er0-er1, @-sp
  00000D7C  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000D84  01006F100140      mov.l   @(0x140:16,er1), er0
  00000D8A  5D00              jsr     @er0
  00000D8C  01106D71          ldm.l   @sp+, er0-er1
  00000D90  5670              rte
