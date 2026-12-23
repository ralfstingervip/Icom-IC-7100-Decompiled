; ============================================================================
; Function: Boot_Vec_035
; Address:  0x000008E6 - 0x00000900 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0000008C (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_035:
  ; XREF IN: 0x0000008C(Code_Near_Jump), 0x0000008C(Data_Offset)
  000008E6  01106DF0          stm.l   er0-er1, @-sp
  000008EA  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  000008F2  01006F10008C      mov.l   @(0x8C:16,er1), er0
  000008F8  5D00              jsr     @er0
  000008FA  01106D71          ldm.l   @sp+, er0-er1
  000008FE  5670              rte
