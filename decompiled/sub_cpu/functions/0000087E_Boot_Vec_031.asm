; ============================================================================
; Function: Boot_Vec_031
; Address:  0x0000087E - 0x00000898 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0000007C (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_031:
  ; XREF IN: 0x0000007C(Code_Near_Jump), 0x0000007C(Data_Offset)
  0000087E  01106DF0          stm.l   er0-er1, @-sp
  00000882  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  0000088A  01006F10007C      mov.l   @(0x7C:16,er1), er0
  00000890  5D00              jsr     @er0
  00000892  01106D71          ldm.l   @sp+, er0-er1
  00000896  5670              rte
