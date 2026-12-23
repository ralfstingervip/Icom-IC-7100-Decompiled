; ============================================================================
; Function: sub_FFF39460
; Address:  0xFFF39460 - 0xFFF3947F (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF39418 (sub_FFF39314) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF02C47 (sub_FFF02C47) [Code_Near_Call]
;   -> 0xFFF02EA8 (sub_FFF02EA8) [Code_Near_Call]
;   -> 0xFFF02CF0 (sub_FFF02CF0) [Code_Near_Jump]
; ============================================================================

sub_FFF39460:
  ; XREF IN: 0xFFF39418(Code_Near_Call)
  FFF39460  6040              sub     #4, sp
  FFF39462  F80400            mov.b   #0, 4+var_4[sp]
  FFF39465  F000              bset    #0, [sp].b
  FFF39467  F001              bset    #1, [sp].b
  FFF39469  05DE97FC          bsr.a   sub_FFF02C47  ; XREF OUT: 0xFFF02C47:sub_FFF02C47
  FFF3946D  6661              mov.l   #6, r1
  FFF3946F  05399AFC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF39473  5801              movu.b  4+var_4[sp], r1
  FFF39475  05339AFC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF39479  6240              add     #4, sp
  FFF3947B  047598FC          bra.a   sub_FFF02CF0  ; XREF OUT: 0xFFF02CF0:sub_FFF02CF0
