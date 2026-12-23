; ============================================================================
; Function: sub_28DF5
; Address:  0x00028DF5 - 0x00028E0D (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0x00016D1B (sub_16D19) [Code_Near_Call]
; Callees (1):
;   -> 0x00028B54 (sub_28B54) [Code_Near_Call]
; ============================================================================

sub_28DF5:
  ; XREF IN: 0x00016D1B(Code_Near_Call)
  00028DF5  EC21AE            amar    *AR1, XAR2
  00028DF8  4EFF              aadd    #-1, SP
  00028DFA  EC019E            amar    *AR0, XAR1
  00028DFD  B44F0238          amar    *+AR2(#238h)
  00028E01  B423              amar    *AR1+
  00028E03  3D14              || mov #1, T0
  00028E05  6C028B54          call    sub_28B54  ; XREF OUT: 0x00028B54:sub_28B54
  00028E09  4E01              aadd    #1, SP
  00028E0B  4804              ret
