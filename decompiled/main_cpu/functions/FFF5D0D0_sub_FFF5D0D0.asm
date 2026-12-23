; ============================================================================
; Function: sub_FFF5D0D0
; Address:  0xFFF5D0D0 - 0xFFF5D0E4 (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5D452 (sub_FFF5D22B) [Code_Near_Call]
; ============================================================================

sub_FFF5D0D0:
  ; XREF IN: 0xFFF5D452(Code_Near_Call)
  FFF5D0D0  6E67              pushm   r6-r7
  FFF5D0D2  EF26              mov.l   r2, r6
  FFF5D0D4  A8A2              mov.l   8[r2], r2
  FFF5D0D6  754314            mov.l   #14h, r3
  FFF5D0D9  EF17              mov.l   r1, r7
  FFF5D0DB  7F8F              smovf
  FFF5D0DD  99E5              mov.w   0Ch[r6], r5
  FFF5D0DF  8575              mov.b   r5, 14h[r7]
  FFF5D0E1  3F6702            rtsd    #8, r6-r7
