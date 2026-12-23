; ============================================================================
; Function: Boot_Vec_056
; Address:  0x00000B08 - 0x00000B22 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000E0 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_056:
  ; XREF IN: 0x000000E0(Code_Near_Jump), 0x000000E0(Data_Offset)
  00000B08  01106DF0          stm.l   er0-er1, @-sp
  00000B0C  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000B14  01006F1000E0      mov.l   @(0xE0:16,er1), er0
  00000B1A  5D00              jsr     @er0
  00000B1C  01106D71          ldm.l   @sp+, er0-er1
  00000B20  5670              rte
