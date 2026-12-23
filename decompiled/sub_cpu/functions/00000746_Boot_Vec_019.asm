; ============================================================================
; Function: Boot_Vec_019
; Address:  0x00000746 - 0x00000760 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0000004C (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_019:
  ; XREF IN: 0x0000004C(Code_Near_Jump), 0x0000004C(Data_Offset)
  00000746  01106DF0          stm.l   er0-er1, @-sp
  0000074A  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000752  01006F10004C      mov.l   @(0x4C:16,er1), er0
  00000758  5D00              jsr     @er0
  0000075A  01106D71          ldm.l   @sp+, er0-er1
  0000075E  5670              rte
