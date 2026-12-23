; ============================================================================
; Function: Boot_Vec_015
; Address:  0x000006DE - 0x000006F8 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0000003C (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_015:
  ; XREF IN: 0x0000003C(Code_Near_Jump), 0x0000003C(Data_Offset)
  000006DE  01106DF0          stm.l   er0-er1, @-sp
  000006E2  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  000006EA  01006F10003C      mov.l   @(0x3C:16,er1), er0
  000006F0  5D00              jsr     @er0
  000006F2  01106D71          ldm.l   @sp+, er0-er1
  000006F6  5670              rte
