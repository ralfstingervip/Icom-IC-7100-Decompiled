; ============================================================================
; Function: sub_10BFE
; Address:  0x00010BFE - 0x00010C1D (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0x000159CB (sub_157E1) [Code_Near_Call]
; ============================================================================

sub_10BFE:
  ; XREF IN: 0x000159CB(Code_Near_Call)
  00010BFE  EC318E00459B      amar    *(#word_8B36), XAR0  ; XREF OUT: 0x00008B36:word_8B36
  00010C04  EC019E            amar    *AR0, XAR1
  00010C07  4D04              || rpt #4
  00010C09  E60300            mov     #0, *AR0+
  00010C0C  E631010047AC      mov     #1, *(#word_8F58)  ; XREF OUT: 0x00008F58:word_8F58
  00010C12  E631000047AA      mov     #0, *(#word_8F54)  ; XREF OUT: 0x00008F54:word_8F54
  00010C18  EC218E            amar    *AR1, XAR0
  00010C1B  4804              ret
