; ============================================================================
; Function: Boot_Vec_108
; Address:  0x00001050 - 0x0000106A (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000001B0 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_108:
  ; XREF IN: 0x000001B0(Code_Near_Jump), 0x000001B0(Data_Offset)
  00001050  01106DF0          stm.l   er0-er1, @-sp
  00001054  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  0000105C  01006F1001B0      mov.l   @(0x1B0:16,er1), er0
  00001062  5D00              jsr     @er0
  00001064  01106D71          ldm.l   @sp+, er0-er1
  00001068  5670              rte
