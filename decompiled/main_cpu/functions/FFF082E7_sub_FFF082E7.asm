; ============================================================================
; Function: sub_FFF082E7
; Address:  0xFFF082E7 - 0xFFF08304 (size=29 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF08336 (sub_FFF0832A) [Code_Near_Call]
;   <- 0xFFF08BD3 (sub_FFF08BBB) [Code_Near_Call]
;   <- 0xFFF08C5B (sub_FFF08C33) [Code_Near_Call]
;   <- 0xFFF097D1 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09CD7 (sub_FFF09CC7) [Code_Near_Call]
;   <- 0xFFF09E11 (sub_FFF09E05) [Code_Near_Call]
;   <- 0xFFF0A102 (sub_FFF0A0F0) [Code_Near_Call]
;   <- 0xFFF0A946 (sub_FFF0A93A) [Code_Near_Call]
;   <- 0xFFF0A96A (sub_FFF0A95E) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AABF (sub_FFF1AABF) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
; ============================================================================

sub_FFF082E7:
  ; XREF IN: 0xFFF08336(Code_Near_Call), 0xFFF08BD3(Code_Near_Call), 0xFFF08C5B(Code_Near_Call), 0xFFF097D1(Code_Near_Call), 0xFFF09CD7(Code_Near_Call), 0xFFF09E11(Code_Near_Call), 0xFFF0A102(Code_Near_Call), 0xFFF0A946(Code_Near_Call), ... (+1)
  FFF082E7  6E67              pushm   r6-r7
  FFF082E9  5B17              movu.b  r1, r7
  FFF082EB  EF71              mov.l   r7, r1
  FFF082ED  05D22701          bsr.a   sub_FFF1AABF  ; XREF OUT: 0xFFF1AABF:sub_FFF1AABF
  FFF082F1  7546FF            mov.l   #-1, r6
  FFF082F4  6101              cmp     #0, r1
  FFF082F6  11                beq.s   loc_FFF082FF  ; XREF OUT: 0xFFF082FF:loc_FFF082FF
  FFF082F7  EF71              mov.l   r7, r1
  FFF082F9  055F2601          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF082FD  EF16              mov.l   r1, r6
loc_FFF082FF:
  ; XREF IN: 0xFFF082F6(Code_Near_Jump)
  FFF082FF  EF61              mov.l   r6, r1
  FFF08301  3F6702            rtsd    #8, r6-r7
