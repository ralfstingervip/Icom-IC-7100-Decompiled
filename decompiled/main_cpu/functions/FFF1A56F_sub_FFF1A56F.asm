; ============================================================================
; Function: sub_FFF1A56F
; Address:  0xFFF1A56F - 0xFFF1A581 (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF237E6 (sub_FFF237C0) [Code_Near_Call]
; ============================================================================

sub_FFF1A56F:
  ; XREF IN: 0xFFF237E6(Code_Near_Call)
  FFF1A56F  5B15              movu.b  r1, r5
  FFF1A571  6335              mul     #3, r5
  FFF1A573  5B22              movu.b  r2, r2
  FFF1A575  FB42B7AFF9FF      mov.l   #unk_FFF9AFB7, r4  ; XREF OUT: 0xFFF9AFB7:unk_FFF9AFB7
  FFF1A57B  4B25              add     r2, r5
  FFF1A57D  FEC541            movu.b  [r5, r4], r1
  FFF1A580  02                rts
