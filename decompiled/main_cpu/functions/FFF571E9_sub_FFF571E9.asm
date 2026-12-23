; ============================================================================
; Function: sub_FFF571E9
; Address:  0xFFF571E9 - 0xFFF571F5 (size=12 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF4D0DD (sub_FFF4D0DD) [Code_Near_Jump]
;   <- 0xFFF4D812 (sub_FFF4D812) [Code_Near_Jump]
;   <- 0xFFF4D840 (sub_FFF4D838) [Code_Near_Call]
;   <- 0xFFF4DB46 (sub_FFF37FCC) [Code_Near_Call]
;   <- 0xFFF4DB76 (sub_FFF4DB72) [Code_Near_Call]
;   <- 0xFFF572D7 (sub_FFF572B9) [Code_Near_Call]
; ============================================================================

sub_FFF571E9:
  ; XREF IN: 0xFFF4D0DD(Code_Near_Jump), 0xFFF4D812(Code_Near_Jump), 0xFFF4D840(Code_Near_Call), 0xFFF4DB46(Code_Near_Call), 0xFFF4DB76(Code_Near_Call), 0xFFF572D7(Code_Near_Call)
  FFF571E9  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF571EF  A8CD              mov.l   0Ch[r4], r5
  FFF571F1  595143            movu.b  43h[r5], r1
  FFF571F4  02                rts
