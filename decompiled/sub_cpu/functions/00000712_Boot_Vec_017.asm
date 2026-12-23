; ============================================================================
; Function: Boot_Vec_017
; Address:  0x00000712 - 0x0000072C (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00000044 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_017:
  ; XREF IN: 0x00000044(Code_Near_Jump), 0x00000044(Data_Offset)
  00000712  01106DF0          stm.l   er0-er1, @-sp
  00000716  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  0000071E  01006F100044      mov.l   @(0x44:16,er1), er0
  00000724  5D00              jsr     @er0
  00000726  01106D71          ldm.l   @sp+, er0-er1
  0000072A  5670              rte
