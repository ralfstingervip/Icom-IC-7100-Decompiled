; ============================================================================
; Function: sub_FFF04812
; Address:  0xFFF04812 - 0xFFF04829 (size=23 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF04978 (sub_FFF04829) [Code_Near_Call]
;   <- 0xFFF04B35 (sub_FFF04B2D) [Code_Near_Call]
; ============================================================================

sub_FFF04812:
  ; XREF IN: 0xFFF04978(Code_Near_Call), 0xFFF04B35(Code_Near_Call)
  FFF04812  5B15              movu.b  r1, r5
  FFF04814  751563            mul     #63h, r5 ; 'c'
  FFF04817  FD74850A          div     #0Ah, r5
  FFF0481B  EF51              mov.l   r5, r1
  FFF0481D  7611FF00          mul     #0FFh, r1
  FFF04821  FD78914A01        divu    #14Ah, r1
  FFF04826  5B11              movu.b  r1, r1
  FFF04828  02                rts
