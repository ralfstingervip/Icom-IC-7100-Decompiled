; ============================================================================
; Function: Boot_Vec_071
; Address:  0x00000C8E - 0x00000CA8 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0000011C (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_071:
  ; XREF IN: 0x0000011C(Code_Near_Jump), 0x0000011C(Data_Offset)
  00000C8E  01106DF0          stm.l   er0-er1, @-sp
  00000C92  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000C9A  01006F10011C      mov.l   @(0x11C:16,er1), er0
  00000CA0  5D00              jsr     @er0
  00000CA2  01106D71          ldm.l   @sp+, er0-er1
  00000CA6  5670              rte
