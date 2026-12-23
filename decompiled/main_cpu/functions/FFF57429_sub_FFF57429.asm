; ============================================================================
; Function: sub_FFF57429
; Address:  0xFFF57429 - 0xFFF57435 (size=12 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4D222 (sub_FFF4D220) [Code_Near_Jump]
;   <- 0xFFF57695 (sub_FFF57661) [Code_Near_Call]
; ============================================================================

sub_FFF57429:
  ; XREF IN: 0xFFF4D222(Code_Near_Jump), 0xFFF57695(Code_Near_Call)
  FFF57429  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF5742F  A8CD              mov.l   0Ch[r4], r5
  FFF57431  C75197            mov.b   r1, 97h[r5]
  FFF57434  02                rts
