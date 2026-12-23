; ============================================================================
; Function: Boot_Vec_067
; Address:  0x00000C26 - 0x00000C40 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0000010C (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_067:
  ; XREF IN: 0x0000010C(Code_Near_Jump), 0x0000010C(Data_Offset)
  00000C26  01106DF0          stm.l   er0-er1, @-sp
  00000C2A  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000C32  01006F10010C      mov.l   @(0x10C:16,er1), er0
  00000C38  5D00              jsr     @er0
  00000C3A  01106D71          ldm.l   @sp+, er0-er1
  00000C3E  5670              rte
