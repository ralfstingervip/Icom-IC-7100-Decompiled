; ============================================================================
; Function: Boot_Vec_098
; Address:  0x00000F4C - 0x00000F66 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000188 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_098:
  ; XREF IN: 0x00000188(Code_Near_Jump), 0x00000188(Data_Offset)
  00000F4C  01106DF0          stm.l   er0-er1, @-sp
  00000F50  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000F58  01006F100188      mov.l   @(0x188:16,er1), er0
  00000F5E  5D00              jsr     @er0
  00000F60  01106D71          ldm.l   @sp+, er0-er1
  00000F64  5670              rte
