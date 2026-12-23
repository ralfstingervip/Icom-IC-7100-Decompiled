; ============================================================================
; Function: sub_FFF7A73C
; Address:  0xFFF7A73C - 0xFFF7A755 (size=25 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF792EB (sub_FFF792EB) [Code_Near_Call]
;   -> 0xFFF7A897 (sub_FFF7A897) [Code_Near_Call]
; ============================================================================

sub_FFF7A73C:
  FFF7A73C  6E67              pushm   r6-r7
  FFF7A73E  EF17              mov.l   r1, r7
  FFF7A740  EC11              mov.l   [r1], r1
  FFF7A742  6602              mov.l   #0, r2
  FFF7A744  05A7EBFF          bsr.a   sub_FFF792EB  ; XREF OUT: 0xFFF792EB:sub_FFF792EB
  FFF7A748  EF16              mov.l   r1, r6
  FFF7A74A  EF71              mov.l   r7, r1
  FFF7A74C  054B0100          bsr.a   sub_FFF7A897  ; XREF OUT: 0xFFF7A897:sub_FFF7A897
  FFF7A750  EF61              mov.l   r6, r1
  FFF7A752  3F6702            rtsd    #8, r6-r7
