; ============================================================================
; Function: sub_FFF662B7
; Address:  0xFFF662B7 - 0xFFF662DF (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6BE36 (sub_FFF6BE08) [Code_Near_Jump]
; ============================================================================

sub_FFF662B7:
  ; XREF IN: 0xFFF6BE36(Code_Near_Jump)
  FFF662B7  7EA6              push.l  r6
  FFF662B9  FB52B81A0000      mov.l   #byte_1AB8, r5  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF662BF  F15118            bset    #1, 18h[r5].b
  FFF662C2  EF26              mov.l   r2, r6
  FFF662C4  EF12              mov.l   r1, r2
  FFF662C6  FB12E21B0100      mov.l   #byte_11BE2, r1  ; XREF OUT: 0x00011BE2:byte_11BE2
  FFF662CC  FB36FF            mov.l   #-1, r3
  FFF662CF  7F87              smovu
  FFF662D1  FB527C1E0000      mov.l   #byte_1E7C, r5  ; XREF OUT: 0x00001E7C:byte_1E7C
  FFF662D7  E356              mov.l   r6, [r5]
  FFF662D9  F86400            mov.b   #0, [r6]
  FFF662DC  3F6601            rtsd    #4, r6-r6
