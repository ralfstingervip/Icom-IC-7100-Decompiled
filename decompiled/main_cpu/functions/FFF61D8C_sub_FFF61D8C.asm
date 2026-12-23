; ============================================================================
; Function: sub_FFF61D8C
; Address:  0xFFF61D8C - 0xFFF61DA0 (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF33B83 (sub_FFF33A74) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CEB8: '--------'
; ============================================================================

sub_FFF61D8C:
  ; XREF IN: 0xFFF33B83(Code_Near_Call)
  FFF61D8C  EF12              mov.l   r1, r2
  FFF61D8E  FB12B8CEF9FF      mov.l   #asc_FFF9CEB8, r1; "--------"  ; XREF OUT: 0xFFF9CEB8:asc_FFF9CEB8
  FFF61D94  6683              mov.l   #8, r3
  FFF61D96  05659801          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF61D9A  6101              cmp     #0, r1
  FFF61D9C  FCDB11            scne.l  r1
  FFF61D9F  02                rts
