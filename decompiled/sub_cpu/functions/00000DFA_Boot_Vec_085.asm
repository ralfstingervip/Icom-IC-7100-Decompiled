; ============================================================================
; Function: Boot_Vec_085
; Address:  0x00000DFA - 0x00000E14 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000154 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_085:
  ; XREF IN: 0x00000154(Code_Near_Jump), 0x00000154(Data_Offset)
  00000DFA  01106DF0          stm.l   er0-er1, @-sp
  00000DFE  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000E06  01006F100154      mov.l   @(0x154:16,er1), er0
  00000E0C  5D00              jsr     @er0
  00000E0E  01106D71          ldm.l   @sp+, er0-er1
  00000E12  5670              rte
