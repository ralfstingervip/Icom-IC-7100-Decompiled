; ============================================================================
; Function: Boot_Vec_100
; Address:  0x00000F80 - 0x00000F9A (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000190 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_100:
  ; XREF IN: 0x00000190(Code_Near_Jump), 0x00000190(Data_Offset)
  00000F80  01106DF0          stm.l   er0-er1, @-sp
  00000F84  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000F8C  01006F100190      mov.l   @(0x190:16,er1), er0
  00000F92  5D00              jsr     @er0
  00000F94  01106D71          ldm.l   @sp+, er0-er1
  00000F98  5670              rte
