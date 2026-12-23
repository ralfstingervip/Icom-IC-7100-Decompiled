; ============================================================================
; Function: sub_FFF5725D
; Address:  0xFFF5725D - 0xFFF5726A (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4D80A (sub_FFF4D80A) [Code_Near_Jump]
; ============================================================================

sub_FFF5725D:
  ; XREF IN: 0xFFF4D80A(Code_Near_Jump)
  FFF5725D  FB52B40F0000      mov.l   #byte_FB4, r5  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57263  A8DC              mov.l   0Ch[r5], r4
  FFF57265  6274              add     #7, r4
  FFF57267  EC41              mov.l   [r4], r1
  FFF57269  02                rts
