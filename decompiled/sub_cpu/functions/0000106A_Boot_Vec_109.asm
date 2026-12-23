; ============================================================================
; Function: Boot_Vec_109
; Address:  0x0000106A - 0x00001084 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000001B4 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_109:
  ; XREF IN: 0x000001B4(Code_Near_Jump), 0x000001B4(Data_Offset)
  0000106A  01106DF0          stm.l   er0-er1, @-sp
  0000106E  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00001076  01006F1001B4      mov.l   @(0x1B4:16,er1), er0
  0000107C  5D00              jsr     @er0
  0000107E  01106D71          ldm.l   @sp+, er0-er1
  00001082  5670              rte
