; ============================================================================
; Function: sub_FFF5E0D7
; Address:  0xFFF5E0D7 - 0xFFF5E0F0 (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0E0F4 (sub_FFF0C94B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5E0D7:
  ; XREF IN: 0xFFF0E0F4(Code_Near_Call)
  FFF5E0D7  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5E0DD  EF12              mov.l   r1, r2
  FFF5E0DF  F8441F            mov.b   #1Fh, [r4]
  FFF5E0E2  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5E0E8  FB36FF            mov.l   #-1, r3
  FFF5E0EB  7F87              smovu
  FFF5E0ED  387EFA            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
