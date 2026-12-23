; ============================================================================
; Function: sub_146EF
; Address:  0x000146EF - 0x0001473C (size=77 bytes, chunks=1)
; Callers (1):
;   <- 0x000161A4 (sub_1619A) [Code_Near_Call]
; ============================================================================

sub_146EF:
  ; XREF IN: 0x000161A4(Code_Near_Call)
  000146EF  E63100001919      mov     #0, *(#word_3232)  ; XREF OUT: 0x00003232:word_3232
  000146F5  E6310000191A      mov     #0, *(#word_3234)  ; XREF OUT: 0x00003234:word_3234
  000146FB  E63100001912      mov     #0, *(#word_3224)  ; XREF OUT: 0x00003224:word_3224
  00014701  EC31BE000100      amar    *(#word_200), XAR3  ; XREF OUT: 0x00000200:word_200
  00014707  0C17FF            rpt     #17FFh
  0001470A  E66300            mov     #0, *AR3+
  0001470D  EC31BE001900      amar    *(#word_3200), XAR3  ; XREF OUT: 0x00003200:word_3200
  00014713  4C14              rpt     #14h
  00014715  E66300            mov     #0, *AR3+
  00014718  EC31BE001915      amar    *(#word_322A), XAR3  ; XREF OUT: 0x0000322A:word_322A
  0001471E  4C05              rpt     #5
  00014720  E66300            mov     #0, *AR3+
  00014723  EC31BE00191E      amar    *(#word_323C), XAR3  ; XREF OUT: 0x0000323C:word_323C
  00014729  4C05              rpt     #5
  0001472B  E66300            mov     #0, *AR3+
  0001472E  E6310000191B      mov     #0, *(#word_3236)  ; XREF OUT: 0x00003236:word_3236
  00014734  E6310000191C      mov     #0, *(#word_3238)  ; XREF OUT: 0x00003238:word_3238
  0001473A  4804              ret
