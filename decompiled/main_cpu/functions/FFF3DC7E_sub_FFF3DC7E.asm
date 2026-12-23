; ============================================================================
; Function: sub_FFF3DC7E
; Address:  0xFFF3DC7E - 0xFFF3DC89 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF05FA9 (sub_FFF05F65) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3E084 (sub_FFF3E084) [Code_Near_Jump]
; ============================================================================

sub_FFF3DC7E:
  ; XREF IN: 0xFFF05FA9(Code_Near_Call)
  FFF3DC7E  6602              mov.l   #0, r2
  FFF3DC80  EF24              mov.l   r2, r4
  FFF3DC82  EF23              mov.l   r2, r3
  FFF3DC84  6611              mov.l   #1, r1
  FFF3DC86  38FE03            bra.w   sub_FFF3E084  ; XREF OUT: 0xFFF3E084:sub_FFF3E084
