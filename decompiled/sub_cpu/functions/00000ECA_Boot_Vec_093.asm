; ============================================================================
; Function: Boot_Vec_093
; Address:  0x00000ECA - 0x00000EE4 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000174 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_093:
  ; XREF IN: 0x00000174(Code_Near_Jump), 0x00000174(Data_Offset)
  00000ECA  01106DF0          stm.l   er0-er1, @-sp
  00000ECE  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000ED6  01006F100174      mov.l   @(0x174:16,er1), er0
  00000EDC  5D00              jsr     @er0
  00000EDE  01106D71          ldm.l   @sp+, er0-er1
  00000EE2  5670              rte
