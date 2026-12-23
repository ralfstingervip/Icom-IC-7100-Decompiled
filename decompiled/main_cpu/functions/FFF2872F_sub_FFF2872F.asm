; ============================================================================
; Function: sub_FFF2872F
; Address:  0xFFF2872F - 0xFFF28738 (size=9 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1CC1A (sub_FFF1CC1A) [Code_Near_Call]
; ============================================================================

sub_FFF2872F:
  FFF2872F  3CEF01            mov.b   #1, 1Fh[r6]
  FFF28732  EF71              mov.l   r7, r1
  FFF28734  05E644FF          bsr.a   sub_FFF1CC1A  ; XREF OUT: 0xFFF1CC1A:sub_FFF1CC1A
