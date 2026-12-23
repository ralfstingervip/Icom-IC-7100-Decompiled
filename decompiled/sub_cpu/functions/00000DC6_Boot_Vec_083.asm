; ============================================================================
; Function: Boot_Vec_083
; Address:  0x00000DC6 - 0x00000DE0 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0000014C (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_083:
  ; XREF IN: 0x0000014C(Code_Near_Jump), 0x0000014C(Data_Offset)
  00000DC6  01106DF0          stm.l   er0-er1, @-sp
  00000DCA  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000DD2  01006F10014C      mov.l   @(0x14C:16,er1), er0
  00000DD8  5D00              jsr     @er0
  00000DDA  01106D71          ldm.l   @sp+, er0-er1
  00000DDE  5670              rte
