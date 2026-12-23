; ============================================================================
; Function: Boot_Vec_097
; Address:  0x00000F32 - 0x00000F4C (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000184 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_097:
  ; XREF IN: 0x00000184(Code_Near_Jump), 0x00000184(Data_Offset)
  00000F32  01106DF0          stm.l   er0-er1, @-sp
  00000F36  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000F3E  01006F100184      mov.l   @(0x184:16,er1), er0
  00000F44  5D00              jsr     @er0
  00000F46  01106D71          ldm.l   @sp+, er0-er1
  00000F4A  5670              rte
