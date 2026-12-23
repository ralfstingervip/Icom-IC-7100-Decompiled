; ============================================================================
; Function: sub_FFF39B07
; Address:  0xFFF39B07 - 0xFFF39B0A (size=3 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35A6E (sub_FFF359DB) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF39B0C (sub_FFF39B0A) [Code_Near_Jump]
; ============================================================================

sub_FFF39B07:
  ; XREF IN: 0xFFF35A6E(Code_Near_Call)
  FFF39B07  6601              mov.l   #0, r1
  FFF39B09  0B                bra.s   loc_FFF39B0C  ; XREF OUT: 0xFFF39B0C:loc_FFF39B0C
