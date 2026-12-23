; ============================================================================
; Function: Boot_Vec_079
; Address:  0x00000D5E - 0x00000D78 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0000013C (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_079:
  ; XREF IN: 0x0000013C(Code_Near_Jump), 0x0000013C(Data_Offset)
  00000D5E  01106DF0          stm.l   er0-er1, @-sp
  00000D62  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000D6A  01006F10013C      mov.l   @(0x13C:16,er1), er0
  00000D70  5D00              jsr     @er0
  00000D72  01106D71          ldm.l   @sp+, er0-er1
  00000D76  5670              rte
