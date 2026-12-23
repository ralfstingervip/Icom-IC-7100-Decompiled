; ============================================================================
; Function: sub_FFF6E3A3
; Address:  0xFFF6E3A3 - 0xFFF6E3AE (size=11 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6D387 (sub_FFF6D22D) [Code_Near_Call]
;   <- 0xFFF6D704 (sub_FFF6D6CF) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF652BD (sub_FFF652BD) [Code_Near_Call]
; ============================================================================

sub_FFF6E3A3:
  ; XREF IN: 0xFFF6D387(Code_Near_Call), 0xFFF6D704(Code_Near_Call)
  FFF6E3A3  6603              mov.l   #0, r3
  FFF6E3A5  6662              mov.l   #6, r2
  FFF6E3A7  05166FFF          bsr.a   sub_FFF652BD  ; XREF OUT: 0xFFF652BD:sub_FFF652BD
  FFF6E3AB  6601              mov.l   #0, r1
  FFF6E3AD  02                rts
