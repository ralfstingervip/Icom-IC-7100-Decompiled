; ============================================================================
; Function: sub_FFF5E0F0
; Address:  0xFFF5E0F0 - 0xFFF5E117 (size=39 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5E0F0:
  FFF5E0F0  7EA6              push.l  r6
  FFF5E0F2  FB3221160100      mov.l   #byte_11621, r3  ; XREF OUT: 0x00011621:byte_11621
  FFF5E0F8  EF26              mov.l   r2, r6
  FFF5E0FA  EF12              mov.l   r1, r2
  FFF5E0FC  F8342F            mov.b   #2Fh, [r3] ; '/'
  FFF5E0FF  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5E105  FB36FF            mov.l   #-1, r3
  FFF5E108  7F87              smovu
  FFF5E10A  FB52B8140000      mov.l   #byte_14B8, r5  ; XREF OUT: 0x000014B8:byte_14B8
  FFF5E110  E356              mov.l   r6, [r5]
  FFF5E112  7EB6              pop     r6
  FFF5E114  3857FA            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
