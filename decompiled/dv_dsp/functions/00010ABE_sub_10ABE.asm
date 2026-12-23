; ============================================================================
; Function: sub_10ABE
; Address:  0x00010ABE - 0x00010AD1 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0x00015951 (sub_157E1) [Code_Near_Call]
; ============================================================================

sub_10ABE:
  ; XREF IN: 0x00015951(Code_Near_Call)
  00010ABE  E631010047AD      mov     #1, *(#word_8F5A)  ; XREF OUT: 0x00008F5A:word_8F5A
  00010AC4  EC31BE0045A0      amar    *(#word_8B40), XAR3  ; XREF OUT: 0x00008B40:word_8B40
  00010ACA  4C05              rpt     #5
  00010ACC  800594            mov     *AR0+, *AR3+
  00010ACF  4804              ret
