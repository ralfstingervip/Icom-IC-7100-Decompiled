; ============================================================================
; Function: sub_FFF5E0BE
; Address:  0xFFF5E0BE - 0xFFF5E0D7 (size=25 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5E0BE:
  FFF5E0BE  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5E0C4  EF12              mov.l   r1, r2
  FFF5E0C6  F84430            mov.b   #30h, [r4] ; '0'
  FFF5E0C9  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5E0CF  FB36FF            mov.l   #-1, r3
  FFF5E0D2  7F87              smovu
  FFF5E0D4  3897FA            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
