; ============================================================================
; Function: sub_FFF57805
; Address:  0xFFF57805 - 0xFFF57811 (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5783F (sub_FFF57811) [Code_Near_Call]
; ============================================================================

sub_FFF57805:
  ; XREF IN: 0xFFF5783F(Code_Near_Call)
  FFF57805  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF5780B  A8CD              mov.l   0Ch[r4], r5
  FFF5780D  C75164            mov.b   r1, 64h[r5]
  FFF57810  02                rts
