; ============================================================================
; Function: sub_80019EC
; Address:  0x080019EC - 0x08001A00 (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0x08001C1C (sub_8001BDC) [Code_Near_Call]
; ============================================================================

sub_80019EC:
  ; XREF IN: 0x08001C1C(Code_Near_Call)
  080019EC  0029              CMP     R1, #0
  080019EE  8189              LDRH    R1, [R0,#0xC]
  080019F0  12BF              ITEE NE
  080019F2  41F40051          ORRNE.W R1, R1, #0x2000
  080019F6  4DF6FF72          MOVWEQ  R2, #0xDFFF
  080019FA  1140              ANDEQ   R1, R2
  080019FC  8181              STRH    R1, [R0,#0xC]
  080019FE  7047              BX      LR
