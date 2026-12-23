; ============================================================================
; Function: sub_FFF5741D
; Address:  0xFFF5741D - 0xFFF57429 (size=12 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4D1F3 (sub_FFF4D1EF) [Code_Near_Call]
;   <- 0xFFF4D7AF (sub_FFF4D7AF) [Code_Near_Jump]
;   <- 0xFFF4DBBF (sub_FFF4DBB2) [Code_Near_Call]
; ============================================================================

sub_FFF5741D:
  ; XREF IN: 0xFFF4D1F3(Code_Near_Call), 0xFFF4D7AF(Code_Near_Jump), 0xFFF4DBBF(Code_Near_Call)
  FFF5741D  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57423  A8CD              mov.l   0Ch[r4], r5
  FFF57425  595197            movu.b  97h[r5], r1
  FFF57428  02                rts
