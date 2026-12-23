; ============================================================================
; Function: sub_FFF577E2
; Address:  0xFFF577E2 - 0xFFF577EE (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4D29D (sub_FFF4D29D) [Code_Near_Jump]
; ============================================================================

sub_FFF577E2:
  ; XREF IN: 0xFFF4D29D(Code_Near_Jump)
  FFF577E2  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF577E8  A8CD              mov.l   0Ch[r4], r5
  FFF577EA  71514B            add     #4Bh, r5, r1 ; 'K'
  FFF577ED  02                rts
