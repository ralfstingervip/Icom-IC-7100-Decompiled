; ============================================================================
; Function: sub_FFF394BC
; Address:  0xFFF394BC - 0xFFF394DF (size=35 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3941D (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF3969D (sub_FFF39626) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF02C47 (sub_FFF02C47) [Code_Near_Call]
;   -> 0xFFF02EA8 (sub_FFF02EA8) [Code_Near_Call]
;   -> 0xFFF02CF0 (sub_FFF02CF0) [Code_Near_Jump]
; ============================================================================

sub_FFF394BC:
  ; XREF IN: 0xFFF3941D(Code_Near_Call), 0xFFF3969D(Code_Near_Call)
  FFF394BC  7EA6              push.l  r6
  FFF394BE  FB4211D90000      mov.l   #byte_D911, r4  ; XREF OUT: 0x0000D911:byte_D911
  FFF394C4  C341              mov.b   r1, [r4]
  FFF394C6  EF16              mov.l   r1, r6
  FFF394C8  057F97FC          bsr.a   sub_FFF02C47  ; XREF OUT: 0xFFF02C47:sub_FFF02C47
  FFF394CC  754176            mov.l   #76h, r1 ; 'v'
  FFF394CF  05D999FC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF394D3  5B61              movu.b  r6, r1
  FFF394D5  05D399FC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF394D9  7EB6              pop     r6
  FFF394DB  041598FC          bra.a   sub_FFF02CF0  ; XREF OUT: 0xFFF02CF0:sub_FFF02CF0
