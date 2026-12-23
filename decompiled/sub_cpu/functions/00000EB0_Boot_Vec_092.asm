; ============================================================================
; Function: Boot_Vec_092
; Address:  0x00000EB0 - 0x00000ECA (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000170 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_092:
  ; XREF IN: 0x00000170(Code_Near_Jump), 0x00000170(Data_Offset)
  00000EB0  01106DF0          stm.l   er0-er1, @-sp
  00000EB4  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000EBC  01006F100170      mov.l   @(0x170:16,er1), er0
  00000EC2  5D00              jsr     @er0
  00000EC4  01106D71          ldm.l   @sp+, er0-er1
  00000EC8  5670              rte
