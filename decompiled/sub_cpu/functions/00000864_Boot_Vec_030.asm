; ============================================================================
; Function: Boot_Vec_030
; Address:  0x00000864 - 0x0000087E (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000078 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_030:
  ; XREF IN: 0x00000078(Code_Near_Jump), 0x00000078(Data_Offset)
  00000864  01106DF0          stm.l   er0-er1, @-sp
  00000868  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000870  01006F100078      mov.l   @(0x78:16,er1), er0
  00000876  5D00              jsr     @er0
  00000878  01106D71          ldm.l   @sp+, er0-er1
  0000087C  5670              rte
