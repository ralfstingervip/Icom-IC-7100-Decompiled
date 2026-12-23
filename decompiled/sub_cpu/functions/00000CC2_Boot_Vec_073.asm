; ============================================================================
; Function: Boot_Vec_073
; Address:  0x00000CC2 - 0x00000CDC (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000124 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_073:
  ; XREF IN: 0x00000124(Code_Near_Jump), 0x00000124(Data_Offset)
  00000CC2  01106DF0          stm.l   er0-er1, @-sp
  00000CC6  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000CCE  01006F100124      mov.l   @(0x124:16,er1), er0
  00000CD4  5D00              jsr     @er0
  00000CD6  01106D71          ldm.l   @sp+, er0-er1
  00000CDA  5670              rte
