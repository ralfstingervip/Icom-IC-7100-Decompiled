; ============================================================================
; Function: sub_FFF5745D
; Address:  0xFFF5745D - 0xFFF57469 (size=12 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF4D27E (sub_FFF4D26C) [Code_Near_Jump]
;   <- 0xFFF4D9A0 (sub_FFF4D907) [Code_Near_Call]
;   <- 0xFFF4DA1D (sub_FFF4D9CC) [Code_Near_Call]
;   <- 0xFFF57752 (sub_FFF5772B) [Code_Near_Call]
;   <- 0xFFF5775A (sub_FFF5772B) [Code_Near_Call]
;   <- 0xFFF577AC (sub_FFF4D2AB) [Code_Near_Call]
;   <- 0xFFF577DC (sub_FFF4D2AB) [Code_Near_Call]
; ============================================================================

sub_FFF5745D:
  ; XREF IN: 0xFFF4D27E(Code_Near_Jump), 0xFFF4D9A0(Code_Near_Call), 0xFFF4DA1D(Code_Near_Call), 0xFFF57752(Code_Near_Call), 0xFFF5775A(Code_Near_Call), 0xFFF577AC(Code_Near_Call), 0xFFF577DC(Code_Near_Call)
  FFF5745D  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57463  A8CD              mov.l   0Ch[r4], r5
  FFF57465  C75148            mov.b   r1, 48h[r5]
  FFF57468  02                rts
