; ============================================================================
; Function: sub_FFF4A0BF
; Address:  0xFFF4A0BF - 0xFFF4A0E5 (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF49B14 (sub_FFF499A6) [Code_Near_Call]
; ============================================================================

sub_FFF4A0BF:
  ; XREF IN: 0xFFF49B14(Code_Near_Call)
  FFF4A0BF  C021              mov.b   [r2], [r1]
  FFF4A0C1  C5210101          mov.b   1[r2], 1[r1]
  FFF4A0C5  C5210202          mov.b   2[r2], 2[r1]
  FFF4A0C9  C5210303          mov.b   3[r2], 3[r1]
  FFF4A0CD  C5210404          mov.b   4[r2], 4[r1]
  FFF4A0D1  C5210605          mov.b   6[r2], 5[r1]
  FFF4A0D5  C5210706          mov.b   7[r2], 6[r1]
  FFF4A0D9  C5210807          mov.b   8[r2], 7[r1]
  FFF4A0DD  3C1830            mov.b   #30h, 8[r1] ; '0'
  FFF4A0E0  C5210909          mov.b   9[r2], 9[r1]
  FFF4A0E4  02                rts
