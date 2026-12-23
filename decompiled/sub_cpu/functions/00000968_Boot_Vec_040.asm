; ============================================================================
; Function: Boot_Vec_040
; Address:  0x00000968 - 0x00000982 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000000A0 (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_040:
  ; XREF IN: 0x000000A0(Code_Near_Jump), 0x000000A0(Data_Offset)
  00000968  01106DF0          stm.l   er0-er1, @-sp
  0000096C  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000974  01006F1000A0      mov.l   @(0xA0:16,er1), er0
  0000097A  5D00              jsr     @er0
  0000097C  01106D71          ldm.l   @sp+, er0-er1
  00000980  5670              rte
