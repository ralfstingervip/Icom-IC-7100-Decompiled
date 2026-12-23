; ============================================================================
; Function: sub_FFF571A2
; Address:  0xFFF571A2 - 0xFFF571AF (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4D377 (sub_FFF4D377) [Code_Near_Jump]
; ============================================================================

sub_FFF571A2:
  ; XREF IN: 0xFFF4D377(Code_Near_Jump)
  FFF571A2  EF12              mov.l   r1, r2
  FFF571A4  FB1209F70000      mov.l   #byte_F709, r1  ; XREF OUT: 0x0000F709:byte_F709
  FFF571AA  6683              mov.l   #8, r3
  FFF571AC  7F8F              smovf
  FFF571AE  02                rts
