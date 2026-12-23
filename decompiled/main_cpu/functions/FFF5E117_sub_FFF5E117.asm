; ============================================================================
; Function: sub_FFF5E117
; Address:  0xFFF5E117 - 0xFFF5E13A (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0DFDD (sub_FFF0C94B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5E117:
  ; XREF IN: 0xFFF0DFDD(Code_Near_Call)
  FFF5E117  EF15              mov.l   r1, r5
  FFF5E119  FB3221160100      mov.l   #byte_11621, r3  ; XREF OUT: 0x00011621:byte_11621
  FFF5E11F  FB4254150000      mov.l   #byte_1554, r4  ; XREF OUT: 0x00001554:byte_1554
  FFF5E125  F83407            mov.b   #7, [r3]
  FFF5E128  E342              mov.l   r2, [r4]
  FFF5E12A  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5E130  EF52              mov.l   r5, r2
  FFF5E132  FB36FF            mov.l   #-1, r3
  FFF5E135  7F87              smovu
  FFF5E137  3834FA            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
