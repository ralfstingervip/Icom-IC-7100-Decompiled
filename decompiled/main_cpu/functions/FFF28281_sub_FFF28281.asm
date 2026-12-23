; ============================================================================
; Function: sub_FFF28281
; Address:  0xFFF28281 - 0xFFF2829F (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF283C0 (sub_FFF283AD) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF1D6D6 (sub_FFF1D6D6) [Code_Near_Call]
;   -> 0xFFF28217 (sub_FFF28217) [Code_Near_Jump]
; ============================================================================

sub_FFF28281:
  ; XREF IN: 0xFFF283C0(Code_Near_Call)
  FFF28281  7EA6              push.l  r6
  FFF28283  FB2229E9F9FF      mov.l   #aM_6, r2; "M:"  ; XREF OUT: 0xFFF9E929:aM_6
  FFF28289  EF16              mov.l   r1, r6
  FFF2828B  057C28FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF2828F  054754FF          bsr.a   sub_FFF1D6D6  ; XREF OUT: 0xFFF1D6D6:sub_FFF1D6D6
  FFF28293  EF12              mov.l   r1, r2
  FFF28295  716102            add     #2, r6, r1
  FFF28298  6683              mov.l   #8, r3
  FFF2829A  7EB6              pop     r6
  FFF2829C  387BFF            bra.w   sub_FFF28217  ; XREF OUT: 0xFFF28217:sub_FFF28217
