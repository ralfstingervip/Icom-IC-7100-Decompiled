; ============================================================================
; Function: Boot_Vec_091
; Address:  0x00000E96 - 0x00000EB0 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0000016C (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_091:
  ; XREF IN: 0x0000016C(Code_Near_Jump), 0x0000016C(Data_Offset)
  00000E96  01106DF0          stm.l   er0-er1, @-sp
  00000E9A  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000EA2  01006F10016C      mov.l   @(0x16C:16,er1), er0
  00000EA8  5D00              jsr     @er0
  00000EAA  01106D71          ldm.l   @sp+, er0-er1
  00000EAE  5670              rte
