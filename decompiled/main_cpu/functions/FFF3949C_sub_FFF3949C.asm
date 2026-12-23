; ============================================================================
; Function: sub_FFF3949C
; Address:  0xFFF3949C - 0xFFF394BC (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF393BB (sub_FFF39314) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF02C47 (sub_FFF02C47) [Code_Near_Call]
;   -> 0xFFF02EA8 (sub_FFF02EA8) [Code_Near_Call]
;   -> 0xFFF02FF7 (sub_FFF02FF7) [Code_Near_Call]
;   -> 0xFFF02E13 (sub_FFF02E13) [Code_Near_Call]
;   -> 0xFFF02CF0 (sub_FFF02CF0) [Code_Near_Call]
; ============================================================================

sub_FFF3949C:
  ; XREF IN: 0xFFF393BB(Code_Near_Call)
  FFF3949C  7EA6              push.l  r6
  FFF3949E  05A997FC          bsr.a   sub_FFF02C47  ; XREF OUT: 0xFFF02C47:sub_FFF02C47
  FFF394A2  7541F6            mov.l   #-0Ah, r1
  FFF394A5  05039AFC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF394A9  054E9BFC          bsr.a   sub_FFF02FF7  ; XREF OUT: 0xFFF02FF7:sub_FFF02FF7
  FFF394AD  EF16              mov.l   r1, r6
  FFF394AF  056499FC          bsr.a   sub_FFF02E13  ; XREF OUT: 0xFFF02E13:sub_FFF02E13
  FFF394B3  053D98FC          bsr.a   sub_FFF02CF0  ; XREF OUT: 0xFFF02CF0:sub_FFF02CF0
  FFF394B7  EF61              mov.l   r6, r1
  FFF394B9  3F6601            rtsd    #4, r6-r6
