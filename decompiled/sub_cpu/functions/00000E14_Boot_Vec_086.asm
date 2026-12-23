; ============================================================================
; Function: Boot_Vec_086
; Address:  0x00000E14 - 0x00000E2E (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000158 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_086:
  ; XREF IN: 0x00000158(Code_Near_Jump), 0x00000158(Data_Offset)
  00000E14  01106DF0          stm.l   er0-er1, @-sp
  00000E18  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000E20  01006F100158      mov.l   @(0x158:16,er1), er0
  00000E26  5D00              jsr     @er0
  00000E28  01106D71          ldm.l   @sp+, er0-er1
  00000E2C  5670              rte
