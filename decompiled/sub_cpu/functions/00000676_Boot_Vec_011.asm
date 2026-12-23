; ============================================================================
; Function: Boot_Vec_011
; Address:  0x00000676 - 0x00000690 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0000002C (non-func) [Code_Near_Jump]
; ============================================================================

Boot_Vec_011:
  ; XREF IN: 0x0000002C(Code_Near_Jump), 0x0000002C(Data_Offset)
  00000676  01106DF0          stm.l   er0-er1, @-sp
  0000067A  01006B2100017FFC  mov.l   @App_VectorTable_Ptr:32, er1  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  00000682  01006F10002C      mov.l   @(0x2C:16,er1), er0
  00000688  5D00              jsr     @er0
  0000068A  01106D71          ldm.l   @sp+, er0-er1
  0000068E  5670              rte
