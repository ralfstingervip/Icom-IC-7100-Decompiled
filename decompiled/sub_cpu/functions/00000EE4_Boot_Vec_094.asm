; ============================================================================
; Function: Boot_Vec_094
; Address:  0x00000EE4 - 0x00000EFE (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000178 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_094:
  ; XREF IN: 0x00000178(Code_Near_Jump), 0x00000178(Data_Offset)
  00000EE4  01106DF0          stm.l   er0-er1, @-sp
  00000EE8  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000EF0  01006F100178      mov.l   @(0x178:16,er1), er0
  00000EF6  5D00              jsr     @er0
  00000EF8  01106D71          ldm.l   @sp+, er0-er1
  00000EFC  5670              rte
