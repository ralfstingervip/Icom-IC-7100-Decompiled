; ============================================================================
; Function: sub_8002300
; Address:  0x08002300 - 0x0800230E (size=14 bytes, chunks=1)
; Callers (2):
;   <- 0x08001B3E (sub_8001AF4) [Code_Near_Call]
;   <- 0x08002380 (sub_8002374) [Code_Near_Jump]
; ============================================================================

sub_8002300:
  ; XREF IN: 0x08001B3E(Code_Near_Call)
  08002300  828B              LDRH    R2, [R0,#0x1C]
  08002302  4FF6F773          MOVW    R3, #0xFFF7
  08002306  1A40              ANDS    R2, R3
loc_8002308:
  ; XREF IN: 0x08002380(Code_Near_Jump)
  08002308  1143              ORRS    R1, R2
  0800230A  8183              STRH    R1, [R0,#0x1C]
  0800230C  7047              BX      LR
