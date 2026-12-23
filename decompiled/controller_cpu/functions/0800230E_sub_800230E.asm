; ============================================================================
; Function: sub_800230E
; Address:  0x0800230E - 0x0800231E (size=16 bytes, chunks=1)
; Callers (2):
;   <- 0x08001B4E (sub_8001AF4) [Code_Near_Call]
;   <- 0x0800238E (sub_8002382) [Code_Near_Jump]
; ============================================================================

sub_800230E:
  ; XREF IN: 0x08001B4E(Code_Near_Call)
  0800230E  828B              LDRH    R2, [R0,#0x1C]
  08002310  4FF2FF73          MOVW    R3, #0xF7FF
  08002314  1A40              ANDS    R2, R3
loc_8002316:
  ; XREF IN: 0x0800238E(Code_Near_Jump)
  08002316  42EA0121          ORR.W   R1, R2, R1,LSL#8
  0800231A  8183              STRH    R1, [R0,#0x1C]
  0800231C  7047              BX      LR
