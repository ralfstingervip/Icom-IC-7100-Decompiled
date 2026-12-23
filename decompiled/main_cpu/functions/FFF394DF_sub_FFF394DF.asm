; ============================================================================
; Function: sub_FFF394DF
; Address:  0xFFF394DF - 0xFFF39501 (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF39423 (sub_FFF39314) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF02C47 (sub_FFF02C47) [Code_Near_Call]
;   -> 0xFFF02EA8 (sub_FFF02EA8) [Code_Near_Call]
;   -> 0xFFF02CF0 (sub_FFF02CF0) [Code_Near_Jump]
; ============================================================================

sub_FFF394DF:
  ; XREF IN: 0xFFF39423(Code_Near_Call)
  FFF394DF  6040              sub     #4, sp
  FFF394E1  F80400            mov.b   #0, 4+var_4[sp]
  FFF394E4  F004              bset    #4, [sp].b
  FFF394E6  F00D              bclr    #5, [sp].b
  FFF394E8  F00E              bclr    #6, [sp].b
  FFF394EA  055D97FC          bsr.a   sub_FFF02C47  ; XREF OUT: 0xFFF02C47:sub_FFF02C47
  FFF394EE  754146            mov.l   #46h, r1 ; 'F'
  FFF394F1  05B799FC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF394F5  5801              movu.b  4+var_4[sp], r1
  FFF394F7  05B199FC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF394FB  6240              add     #4, sp
  FFF394FD  04F397FC          bra.a   sub_FFF02CF0  ; XREF OUT: 0xFFF02CF0:sub_FFF02CF0
