; ============================================================================
; Function: Boot_Vec_070
; Address:  0x00000C74 - 0x00000C8E (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000118 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_070:
  ; XREF IN: 0x00000118(Code_Near_Jump), 0x00000118(Data_Offset)
  00000C74  01106DF0          stm.l   er0-er1, @-sp
  00000C78  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000C80  01006F100118      mov.l   @(0x118:16,er1), er0
  00000C86  5D00              jsr     @er0
  00000C88  01106D71          ldm.l   @sp+, er0-er1
  00000C8C  5670              rte
