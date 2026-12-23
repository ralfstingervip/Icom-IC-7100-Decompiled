; ============================================================================
; Function: sub_FFF57411
; Address:  0xFFF57411 - 0xFFF5741D (size=12 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF4D1EB (sub_FFF4D1E9) [Code_Near_Jump]
;   <- 0xFFF57658 (sub_FFF5763B) [Code_Near_Call]
;   <- 0xFFF576A1 (sub_FFF57661) [Code_Near_Call]
;   <- 0xFFF57702 (sub_FFF576AD) [Code_Near_Call]
;   <- 0xFFF57766 (sub_FFF5772B) [Code_Near_Call]
;   <- 0xFFF577B9 (sub_FFF4D2AB) [Code_Near_Call]
; ============================================================================

sub_FFF57411:
  ; XREF IN: 0xFFF4D1EB(Code_Near_Jump), 0xFFF57658(Code_Near_Call), 0xFFF576A1(Code_Near_Call), 0xFFF57702(Code_Near_Call), 0xFFF57766(Code_Near_Call), 0xFFF577B9(Code_Near_Call)
  FFF57411  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57417  A8CD              mov.l   0Ch[r4], r5
  FFF57419  C75146            mov.b   r1, 46h[r5]
  FFF5741C  02                rts
