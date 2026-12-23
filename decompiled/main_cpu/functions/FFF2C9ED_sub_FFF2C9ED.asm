; ============================================================================
; Function: sub_FFF2C9ED
; Address:  0xFFF2C9ED - 0xFFF2C9FF (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2CA18 (sub_FFF2C9FF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4B21E (sub_FFF4B21E) [Code_Near_Call]
;   -> 0xFFF4B230 (sub_FFF4B230) [Code_Near_Jump]
; ============================================================================

sub_FFF2C9ED:
  ; XREF IN: 0xFFF2CA18(Code_Near_Call)
  FFF2C9ED  7EA6              push.l  r6
  FFF2C9EF  EF16              mov.l   r1, r6
  FFF2C9F1  052DE801          bsr.a   sub_FFF4B21E  ; XREF OUT: 0xFFF4B21E:sub_FFF4B21E
  FFF2C9F5  EF12              mov.l   r1, r2
  FFF2C9F7  EF61              mov.l   r6, r1
  FFF2C9F9  7EB6              pop     r6
  FFF2C9FB  0435E801          bra.a   sub_FFF4B230  ; XREF OUT: 0xFFF4B230:sub_FFF4B230
