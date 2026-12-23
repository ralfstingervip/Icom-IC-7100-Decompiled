; ============================================================================
; Function: Boot_Vec_105
; Address:  0x00001002 - 0x0000101C (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000001A4 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_105:
  ; XREF IN: 0x000001A4(Code_Near_Jump), 0x000001A4(Data_Offset)
  00001002  01106DF0          stm.l   er0-er1, @-sp
  00001006  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  0000100E  01006F1001A4      mov.l   @(0x1A4:16,er1), er0
  00001014  5D00              jsr     @er0
  00001016  01106D71          ldm.l   @sp+, er0-er1
  0000101A  5670              rte
