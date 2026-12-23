; ============================================================================
; Function: sub_FFF449B5
; Address:  0xFFF449B5 - 0xFFF449D0 (size=27 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1C70D (sub_FFF1C6B9) [Code_Near_Call]
;   <- 0xFFF4DC3F (sub_FFF4DBF6) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
; ============================================================================

sub_FFF449B5:
  ; XREF IN: 0xFFF1C70D(Code_Near_Call), 0xFFF4DC3F(Code_Near_Jump)
  FFF449B5  6040              sub     #4, sp
  FFF449B7  6605              mov.l   #0, r5
  FFF449B9  E301              mov.l   r1, 4+var_4[sp]
  FFF449BB  C301              mov.b   r1, 4+var_4[sp]
  FFF449BD  7351C1FB01        add     #1FBC1h, r5, r1
  FFF449C2  6604              mov.l   #0, r4
  FFF449C4  EF02              mov.l   sp, r2
  FFF449C6  4341              sub     r4, r1
  FFF449C8  6613              mov.l   #1, r3
  FFF449CA  05832BFD          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF449CE  6701              rtsd    #1
