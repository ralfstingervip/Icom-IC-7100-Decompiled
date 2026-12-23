; ============================================================================
; Function: Boot_Vec_095
; Address:  0x00000EFE - 0x00000F18 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0000017C (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_095:
  ; XREF IN: 0x0000017C(Code_Near_Jump), 0x0000017C(Data_Offset)
  00000EFE  01106DF0          stm.l   er0-er1, @-sp
  00000F02  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000F0A  01006F10017C      mov.l   @(0x17C:16,er1), er0
  00000F10  5D00              jsr     @er0
  00000F12  01106D71          ldm.l   @sp+, er0-er1
  00000F16  5670              rte
