; ============================================================================
; Function: sub_FFF5D0E4
; Address:  0xFFF5D0E4 - 0xFFF5D0F8 (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5D5AF (sub_FFF5D47F) [Code_Near_Call]
; ============================================================================

sub_FFF5D0E4:
  ; XREF IN: 0xFFF5D5AF(Code_Near_Call)
  FFF5D0E4  6E67              pushm   r6-r7
  FFF5D0E6  EF26              mov.l   r2, r6
  FFF5D0E8  A8A2              mov.l   8[r2], r2
  FFF5D0EA  754314            mov.l   #14h, r3
  FFF5D0ED  EF17              mov.l   r1, r7
  FFF5D0EF  7F8F              smovf
  FFF5D0F1  99E5              mov.w   0Ch[r6], r5
  FFF5D0F3  8575              mov.b   r5, 14h[r7]
  FFF5D0F5  3F6702            rtsd    #8, r6-r7
