; ============================================================================
; Function: sub_FFF577FA
; Address:  0xFFF577FA - 0xFFF57805 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF57828 (sub_FFF57811) [Code_Near_Call]
; ============================================================================

sub_FFF577FA:
  ; XREF IN: 0xFFF57828(Code_Near_Call)
  FFF577FA  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57800  A8CD              mov.l   0Ch[r4], r5
  FFF57802  8451              mov.b   r1, 10h[r5]
  FFF57804  02                rts
