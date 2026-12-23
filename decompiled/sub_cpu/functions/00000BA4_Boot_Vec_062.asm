; ============================================================================
; Function: Boot_Vec_062
; Address:  0x00000BA4 - 0x00000BBE (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000F8 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_062:
  ; XREF IN: 0x000000F8(Code_Near_Jump), 0x000000F8(Data_Offset)
  00000BA4  01106DF0          stm.l   er0-er1, @-sp
  00000BA8  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000BB0  01006F1000F8      mov.l   @(0xF8:16,er1), er0
  00000BB6  5D00              jsr     @er0
  00000BB8  01106D71          ldm.l   @sp+, er0-er1
  00000BBC  5670              rte
