; ============================================================================
; Function: Boot_Vec_096
; Address:  0x00000F18 - 0x00000F32 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000180 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_096:
  ; XREF IN: 0x00000180(Code_Near_Jump), 0x00000180(Data_Offset)
  00000F18  01106DF0          stm.l   er0-er1, @-sp
  00000F1C  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000F24  01006F100180      mov.l   @(0x180:16,er1), er0
  00000F2A  5D00              jsr     @er0
  00000F2C  01106D71          ldm.l   @sp+, er0-er1
  00000F30  5670              rte
