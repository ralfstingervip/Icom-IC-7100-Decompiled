; ============================================================================
; Function: Boot_Vec_010
; Address:  0x0000065C - 0x00000676 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000028 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_010:
  ; XREF IN: 0x00000028(Code_Near_Jump), 0x00000028(Data_Offset)
  0000065C  01106DF0          stm.l   er0-er1, @-sp
  00000660  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000668  01006F100028      mov.l   @(0x28:16,er1), er0
  0000066E  5D00              jsr     @er0
  00000670  01106D71          ldm.l   @sp+, er0-er1
  00000674  5670              rte
