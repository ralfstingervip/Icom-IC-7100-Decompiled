; ============================================================================
; Function: Boot_Vec_057
; Address:  0x00000B22 - 0x00000B3C (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000E4 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_057:
  ; XREF IN: 0x000000E4(Code_Near_Jump), 0x000000E4(Data_Offset)
  00000B22  01106DF0          stm.l   er0-er1, @-sp
  00000B26  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000B2E  01006F1000E4      mov.l   @(0xE4:16,er1), er0
  00000B34  5D00              jsr     @er0
  00000B36  01106D71          ldm.l   @sp+, er0-er1
  00000B3A  5670              rte
