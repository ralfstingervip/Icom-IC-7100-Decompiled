; ============================================================================
; Function: Boot_Vec_087
; Address:  0x00000E2E - 0x00000E48 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0000015C (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_087:
  ; XREF IN: 0x0000015C(Code_Near_Jump), 0x0000015C(Data_Offset)
  00000E2E  01106DF0          stm.l   er0-er1, @-sp
  00000E32  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000E3A  01006F10015C      mov.l   @(0x15C:16,er1), er0
  00000E40  5D00              jsr     @er0
  00000E42  01106D71          ldm.l   @sp+, er0-er1
  00000E46  5670              rte
