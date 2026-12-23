; ============================================================================
; Function: Boot_Vec_012
; Address:  0x00000690 - 0x000006AA (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000030 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_012:
  ; XREF IN: 0x00000030(Code_Near_Jump), 0x00000030(Data_Offset)
  00000690  01106DF0          stm.l   er0-er1, @-sp
  00000694  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  0000069C  01006F100030      mov.l   @(0x30:16,er1), er0
  000006A2  5D00              jsr     @er0
  000006A4  01106D71          ldm.l   @sp+, er0-er1
  000006A8  5670              rte
