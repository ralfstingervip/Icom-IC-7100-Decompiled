; ============================================================================
; Function: sub_FFF5E0A5
; Address:  0xFFF5E0A5 - 0xFFF5E0BE (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6916D (sub_FFF69080) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5E0A5:
  ; XREF IN: 0xFFF6916D(Code_Near_Call)
  FFF5E0A5  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5E0AB  EF12              mov.l   r1, r2
  FFF5E0AD  F8441E            mov.b   #1Eh, [r4]
  FFF5E0B0  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5E0B6  FB36FF            mov.l   #-1, r3
  FFF5E0B9  7F87              smovu
  FFF5E0BB  38B0FA            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
