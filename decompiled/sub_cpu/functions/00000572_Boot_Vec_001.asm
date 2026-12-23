; ============================================================================
; Function: Boot_Vec_001
; Address:  0x00000572 - 0x0000058C (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000004 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_001:
  ; XREF IN: 0x00000004(Code_Near_Jump), 0x00000004(Data_Offset)
  00000572  01106DF0          stm.l   er0-er1, @-sp
  00000576  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  0000057E  01006F100004      mov.l   @(4:16,er1), er0
  00000584  5D00              jsr     @er0
  00000586  01106D71          ldm.l   @sp+, er0-er1
  0000058A  5670              rte
