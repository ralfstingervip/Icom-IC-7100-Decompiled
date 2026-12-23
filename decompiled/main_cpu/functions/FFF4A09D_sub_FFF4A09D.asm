; ============================================================================
; Function: sub_FFF4A09D
; Address:  0xFFF4A09D - 0xFFF4A0BF (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF49B08 (sub_FFF499A6) [Code_Near_Call]
; ============================================================================

sub_FFF4A09D:
  ; XREF IN: 0xFFF49B08(Code_Near_Call)
  FFF4A09D  C021              mov.b   [r2], [r1]
  FFF4A09F  C5210101          mov.b   1[r2], 1[r1]
  FFF4A0A3  C5210202          mov.b   2[r2], 2[r1]
  FFF4A0A7  C5210303          mov.b   3[r2], 3[r1]
  FFF4A0AB  C5210504          mov.b   5[r2], 4[r1]
  FFF4A0AF  C5210605          mov.b   6[r2], 5[r1]
  FFF4A0B3  C5210706          mov.b   7[r2], 6[r1]
  FFF4A0B7  3C1730            mov.b   #30h, 7[r1] ; '0'
  FFF4A0BA  C5210808          mov.b   8[r2], 8[r1]
  FFF4A0BE  02                rts
