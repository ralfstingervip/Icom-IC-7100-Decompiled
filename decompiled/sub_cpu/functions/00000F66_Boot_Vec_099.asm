; ============================================================================
; Function: Boot_Vec_099
; Address:  0x00000F66 - 0x00000F80 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0000018C (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_099:
  ; XREF IN: 0x0000018C(Code_Near_Jump), 0x0000018C(Data_Offset)
  00000F66  01106DF0          stm.l   er0-er1, @-sp
  00000F6A  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000F72  01006F10018C      mov.l   @(0x18C:16,er1), er0
  00000F78  5D00              jsr     @er0
  00000F7A  01106D71          ldm.l   @sp+, er0-er1
  00000F7E  5670              rte
