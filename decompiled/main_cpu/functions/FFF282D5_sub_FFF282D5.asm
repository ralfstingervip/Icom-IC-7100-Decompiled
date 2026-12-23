; ============================================================================
; Function: sub_FFF282D5
; Address:  0xFFF282D5 - 0xFFF282F3 (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28541 (sub_FFF284F7) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF1D6CF (sub_FFF1D6CF) [Code_Near_Call]
;   -> 0xFFF28217 (sub_FFF28217) [Code_Near_Jump]
; Strings referenced (1):
;   0xFFF9E934: 'USER AREA:'
; ============================================================================

sub_FFF282D5:
  ; XREF IN: 0xFFF28541(Code_Near_Call)
  FFF282D5  7EA6              push.l  r6
  FFF282D7  FB2234E9F9FF      mov.l   #aUserArea, r2; "USER AREA:"  ; XREF OUT: 0xFFF9E934:aUserArea
  FFF282DD  EF16              mov.l   r1, r6
  FFF282DF  052828FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF282E3  05EC53FF          bsr.a   sub_FFF1D6CF  ; XREF OUT: 0xFFF1D6CF:sub_FFF1D6CF
  FFF282E7  EF12              mov.l   r1, r2
  FFF282E9  71610A            add     #0Ah, r6, r1
  FFF282EC  6683              mov.l   #8, r3
  FFF282EE  7EB6              pop     r6
  FFF282F0  3827FF            bra.w   sub_FFF28217  ; XREF OUT: 0xFFF28217:sub_FFF28217
