; ============================================================================
; Function: Boot_Vec_104
; Address:  0x00000FE8 - 0x00001002 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000001A0 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_104:
  ; XREF IN: 0x000001A0(Code_Near_Jump), 0x000001A0(Data_Offset)
  00000FE8  01106DF0          stm.l   er0-er1, @-sp
  00000FEC  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000FF4  01006F1001A0      mov.l   @(0x1A0:16,er1), er0
  00000FFA  5D00              jsr     @er0
  00000FFC  01106D71          ldm.l   @sp+, er0-er1
  00001000  5670              rte
