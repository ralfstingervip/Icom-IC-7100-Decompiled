; ============================================================================
; Function: sub_14F28
; Address:  0x00014F28 - 0x00014F5A (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0x00014AFB (sub_14AE7) [Code_Near_Call]
; ============================================================================

sub_14F28:
  ; XREF IN: 0x00014AFB(Code_Near_Call)
  00014F28  EC31BE0047E0      amar    *(#word_8FC0), XAR3  ; XREF OUT: 0x00008FC0:word_8FC0
  00014F2E  0C0191            rpt     #191h
  00014F31  E66300            mov     #0, *AR3+
  00014F34  EC31BE0047B3      amar    *(#word_8F66), XAR3  ; XREF OUT: 0x00008F66:word_8F66
  00014F3A  4C2C              rpt     #2Ch
  00014F3C  E66300            mov     #0, *AR3+
  00014F3F  FB31080000496C    mov     #800h, *(#word_92D8)  ; XREF OUT: 0x000092D8:word_92D8
  00014F46  FB31080000496E    mov     #800h, *(#word_92DC)  ; XREF OUT: 0x000092DC:word_92DC
  00014F4D  E631030047E7      mov     #3, *(#word_8FCE)  ; XREF OUT: 0x00008FCE:word_8FCE
  00014F53  C431004971        mov     T0, *(#word_92E2)  ; XREF OUT: 0x000092E2:word_92E2
  00014F58  4804              ret
