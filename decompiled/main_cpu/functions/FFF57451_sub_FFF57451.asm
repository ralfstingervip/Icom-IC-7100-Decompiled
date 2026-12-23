; ============================================================================
; Function: sub_FFF57451
; Address:  0xFFF57451 - 0xFFF5745D (size=12 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF4D255 (sub_FFF4D23C) [Code_Near_Call]
;   <- 0xFFF4D7D3 (sub_FFF4D7BF) [Code_Near_Call]
;   <- 0xFFF4D9D8 (sub_FFF4D9CC) [Code_Near_Call]
;   <- 0xFFF5772F (sub_FFF5772B) [Code_Near_Call]
;   <- 0xFFF5777A (sub_FFF4D2AB) [Code_Near_Call]
; ============================================================================

sub_FFF57451:
  ; XREF IN: 0xFFF4D255(Code_Near_Call), 0xFFF4D7D3(Code_Near_Call), 0xFFF4D9D8(Code_Near_Call), 0xFFF5772F(Code_Near_Call), 0xFFF5777A(Code_Near_Call)
  FFF57451  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57457  A8CD              mov.l   0Ch[r4], r5
  FFF57459  595148            movu.b  48h[r5], r1
  FFF5745C  02                rts
