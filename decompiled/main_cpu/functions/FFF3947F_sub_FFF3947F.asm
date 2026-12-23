; ============================================================================
; Function: sub_FFF3947F
; Address:  0xFFF3947F - 0xFFF3949C (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF393B8 (sub_FFF39314) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF02C47 (sub_FFF02C47) [Code_Near_Call]
;   -> 0xFFF02EA8 (sub_FFF02EA8) [Code_Near_Call]
;   -> 0xFFF02CF0 (sub_FFF02CF0) [Code_Near_Jump]
; ============================================================================

sub_FFF3947F:
  ; XREF IN: 0xFFF393B8(Code_Near_Call)
  FFF3947F  6040              sub     #4, sp
  FFF39481  F80400            mov.b   #0, 4+var_4[sp]
  FFF39484  F001              bset    #1, [sp].b
  FFF39486  05C197FC          bsr.a   sub_FFF02C47  ; XREF OUT: 0xFFF02C47:sub_FFF02C47
  FFF3948A  6661              mov.l   #6, r1
  FFF3948C  051C9AFC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF39490  5801              movu.b  4+var_4[sp], r1
  FFF39492  05169AFC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF39496  6240              add     #4, sp
  FFF39498  045898FC          bra.a   sub_FFF02CF0  ; XREF OUT: 0xFFF02CF0:sub_FFF02CF0
