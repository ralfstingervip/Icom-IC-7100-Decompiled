; ============================================================================
; Function: Boot_Vec_027
; Address:  0x00000816 - 0x00000830 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0000006C (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_027:
  ; XREF IN: 0x0000006C(Code_Near_Jump), 0x0000006C(Data_Offset)
  00000816  01106DF0          stm.l   er0-er1, @-sp
  0000081A  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000822  01006F10006C      mov.l   @(0x6C:16,er1), er0
  00000828  5D00              jsr     @er0
  0000082A  01106D71          ldm.l   @sp+, er0-er1
  0000082E  5670              rte
