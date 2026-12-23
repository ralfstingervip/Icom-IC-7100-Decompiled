; ============================================================================
; Function: sub_FFF16635
; Address:  0xFFF16635 - 0xFFF16649 (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF15E46 (sub_FFF15E38) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Jump]
; ============================================================================

sub_FFF16635:
  ; XREF IN: 0xFFF15E46(Code_Near_Call)
  FFF16635  05EC5701          bsr.a   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF16639  FB52E0050000      mov.l   #byte_5E0, r5  ; XREF OUT: 0x000005E0:byte_5E0
  FFF1663F  EF13              mov.l   r1, r3
  FFF16641  B152              movu.b  4[r5], r2
  FFF16643  EC51              mov.l   [r5], r1
  FFF16645  04424D00          bra.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
