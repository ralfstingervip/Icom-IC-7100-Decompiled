; ============================================================================
; Function: sub_10BE5
; Address:  0x00010BE5 - 0x00010BFE (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0x000158B0 (sub_157E1) [Code_Near_Call]
; ============================================================================

sub_10BE5:
  ; XREF IN: 0x000158B0(Code_Near_Call)
  00010BE5  E631030047AD      mov     #3, *(#word_8F5A)  ; XREF OUT: 0x00008F5A:word_8F5A
  00010BEB  E631000047AA      mov     #0, *(#word_8F54)  ; XREF OUT: 0x00008F54:word_8F54
  00010BF1  EC31BE00459B      amar    *(#word_8B36), XAR3  ; XREF OUT: 0x00008B36:word_8B36
  00010BF7  4C0B              rpt     #0Bh
  00010BF9  800594            mov     *AR0+, *AR3+
  00010BFC  4804              ret
