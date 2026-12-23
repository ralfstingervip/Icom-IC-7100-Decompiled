; ============================================================================
; Function: Boot_Vec_045
; Address:  0x000009EA - 0x00000A04 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000B4 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_045:
  ; XREF IN: 0x000000B4(Code_Near_Jump), 0x000000B4(Data_Offset)
  000009EA  01106DF0          stm.l   er0-er1, @-sp
  000009EE  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  000009F6  01006F1000B4      mov.l   @(0xB4:16,er1), er0
  000009FC  5D00              jsr     @er0
  000009FE  01106D71          ldm.l   @sp+, er0-er1
  00000A02  5670              rte
