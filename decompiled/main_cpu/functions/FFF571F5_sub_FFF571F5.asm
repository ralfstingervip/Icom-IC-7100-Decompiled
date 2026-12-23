; ============================================================================
; Function: sub_FFF571F5
; Address:  0xFFF571F5 - 0xFFF57201 (size=12 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4D0E3 (sub_FFF4D0E1) [Code_Near_Jump]
;   <- 0xFFF5738E (sub_FFF57360) [Code_Near_Call]
; ============================================================================

sub_FFF571F5:
  ; XREF IN: 0xFFF4D0E3(Code_Near_Jump), 0xFFF5738E(Code_Near_Call)
  FFF571F5  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF571FB  A8CD              mov.l   0Ch[r4], r5
  FFF571FD  C75143            mov.b   r1, 43h[r5]
  FFF57200  02                rts
