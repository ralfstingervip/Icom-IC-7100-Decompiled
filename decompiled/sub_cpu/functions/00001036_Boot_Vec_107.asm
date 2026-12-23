; ============================================================================
; Function: Boot_Vec_107
; Address:  0x00001036 - 0x00001050 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000001AC (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_107:
  ; XREF IN: 0x000001AC(Code_Near_Jump), 0x000001AC(Data_Offset)
  00001036  01106DF0          stm.l   er0-er1, @-sp
  0000103A  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00001042  01006F1001AC      mov.l   @(0x1AC:16,er1), er0
  00001048  5D00              jsr     @er0
  0000104A  01106D71          ldm.l   @sp+, er0-er1
  0000104E  5670              rte
