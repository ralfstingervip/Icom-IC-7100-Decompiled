; ============================================================================
; Function: sub_FFF5726A
; Address:  0xFFF5726A - 0xFFF57275 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4D80E (sub_FFF4D80E) [Code_Near_Jump]
; ============================================================================

sub_FFF5726A:
  ; XREF IN: 0xFFF4D80E(Code_Near_Jump)
  FFF5726A  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57270  A8CD              mov.l   0Ch[r4], r5
  FFF57272  B451              movu.b  10h[r5], r1
  FFF57274  02                rts
