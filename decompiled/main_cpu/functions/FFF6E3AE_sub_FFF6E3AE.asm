; ============================================================================
; Function: sub_FFF6E3AE
; Address:  0xFFF6E3AE - 0xFFF6E3B9 (size=11 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6E6F6 (sub_FFF6E59C) [Code_Near_Call]
;   <- 0xFFF6EA73 (sub_FFF6EA3E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF652BD (sub_FFF652BD) [Code_Near_Call]
; ============================================================================

sub_FFF6E3AE:
  ; XREF IN: 0xFFF6E6F6(Code_Near_Call), 0xFFF6EA73(Code_Near_Call)
  FFF6E3AE  6603              mov.l   #0, r3
  FFF6E3B0  6652              mov.l   #5, r2
  FFF6E3B2  050B6FFF          bsr.a   sub_FFF652BD  ; XREF OUT: 0xFFF652BD:sub_FFF652BD
  FFF6E3B6  6601              mov.l   #0, r1
  FFF6E3B8  02                rts
