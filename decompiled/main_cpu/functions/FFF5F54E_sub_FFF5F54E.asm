; ============================================================================
; Function: sub_FFF5F54E
; Address:  0xFFF5F54E - 0xFFF5F562 (size=20 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5F6CA (sub_FFF5F6C0) [Code_Near_Call]
;   <- 0xFFF6DE63 (sub_FFF6DE63) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF5D642 (sub_FFF5D642) [Code_Near_Call]
; ============================================================================

sub_FFF5F54E:
  ; XREF IN: 0xFFF5F6CA(Code_Near_Call), 0xFFF6DE63(Code_Near_Jump)
  FFF5F54E  7EA6              push.l  r6
  FFF5F550  7100CC            add     #-34h, sp, sp
  FFF5F553  EF26              mov.l   r2, r6
  FFF5F555  EF02              mov.l   sp, r2
  FFF5F557  39EBE0            bsr.w   sub_FFF5D642  ; XREF OUT: 0xFFF5D642:sub_FFF5D642
  FFF5F55A  E10605            mov.l   34h+var_20[sp], [r6]
  FFF5F55D  CF11              mov.b   r1, r1
  FFF5F55F  3F660E            rtsd    #38h, r6-r6
