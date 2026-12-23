; ============================================================================
; Function: sub_FFF2CC3B
; Address:  0xFFF2CC3B - 0xFFF2CC47 (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2CCEF (sub_FFF2CCBC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AD69 (sub_FFF1AD69) [Code_Near_Jump]
; ============================================================================

sub_FFF2CC3B:
  ; XREF IN: 0xFFF2CCEF(Code_Near_Call)
  FFF2CC3B  5B24              movu.b  r2, r4
  FFF2CC3D  66C3              mov.l   #0Ch, r3
  FFF2CC3F  6612              mov.l   #1, r2
  FFF2CC41  5B11              movu.b  r1, r1
  FFF2CC43  0426E1FE          bra.a   sub_FFF1AD69  ; XREF OUT: 0xFFF1AD69:sub_FFF1AD69
