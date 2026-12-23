; ============================================================================
; Function: sub_FFF6E3B9
; Address:  0xFFF6E3B9 - 0xFFF6E3C4 (size=11 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6F7E8 (sub_FFF6F6F8) [Code_Near_Call]
;   <- 0xFFF6FC41 (sub_FFF6FC00) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF652BD (sub_FFF652BD) [Code_Near_Call]
; ============================================================================

sub_FFF6E3B9:
  ; XREF IN: 0xFFF6F7E8(Code_Near_Call), 0xFFF6FC41(Code_Near_Call)
  FFF6E3B9  6603              mov.l   #0, r3
  FFF6E3BB  6672              mov.l   #7, r2
  FFF6E3BD  05006FFF          bsr.a   sub_FFF652BD  ; XREF OUT: 0xFFF652BD:sub_FFF652BD
  FFF6E3C1  6601              mov.l   #0, r1
  FFF6E3C3  02                rts
