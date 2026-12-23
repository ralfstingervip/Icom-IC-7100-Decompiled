; ============================================================================
; Function: sub_FFF3DC73
; Address:  0xFFF3DC73 - 0xFFF3DC7E (size=11 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF06070 (sub_FFF05F65) [Code_Near_Call]
;   <- 0xFFF1B7A4 (sub_FFF1B771) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3E084 (sub_FFF3E084) [Code_Near_Jump]
; ============================================================================

sub_FFF3DC73:
  ; XREF IN: 0xFFF06070(Code_Near_Call), 0xFFF1B7A4(Code_Near_Call)
  FFF3DC73  6602              mov.l   #0, r2
  FFF3DC75  EF24              mov.l   r2, r4
  FFF3DC77  EF23              mov.l   r2, r3
  FFF3DC79  EF21              mov.l   r2, r1
  FFF3DC7B  380904            bra.w   sub_FFF3E084  ; XREF OUT: 0xFFF3E084:sub_FFF3E084
