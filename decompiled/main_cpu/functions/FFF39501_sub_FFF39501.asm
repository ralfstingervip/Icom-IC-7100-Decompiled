; ============================================================================
; Function: sub_FFF39501
; Address:  0xFFF39501 - 0xFFF39516 (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF39426 (sub_FFF39314) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF02C47 (sub_FFF02C47) [Code_Near_Call]
;   -> 0xFFF02EA8 (sub_FFF02EA8) [Code_Near_Call]
;   -> 0xFFF02CF0 (sub_FFF02CF0) [Code_Near_Jump]
; ============================================================================

sub_FFF39501:
  ; XREF IN: 0xFFF39426(Code_Near_Call)
  FFF39501  054697FC          bsr.a   sub_FFF02C47  ; XREF OUT: 0xFFF02C47:sub_FFF02C47
  FFF39505  754156            mov.l   #56h, r1 ; 'V'
  FFF39508  05A099FC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF3950C  6611              mov.l   #1, r1
  FFF3950E  059A99FC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF39512  04DE97FC          bra.a   sub_FFF02CF0  ; XREF OUT: 0xFFF02CF0:sub_FFF02CF0
