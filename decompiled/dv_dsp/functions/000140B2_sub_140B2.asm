; ============================================================================
; Function: sub_140B2
; Address:  0x000140B2 - 0x000140BF (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0x000156EF (sub_156C5) [Code_Near_Call]
; ============================================================================

sub_140B2:
  ; XREF IN: 0x000156EF(Code_Near_Call)
  000140B2  EC31BE002DED      amar    *(#word_5BDA), XAR3  ; XREF OUT: 0x00005BDA:word_5BDA
  000140B8  4C02              rpt     #2
  000140BA  800594            mov     *AR0+, *AR3+
  000140BD  4804              ret
