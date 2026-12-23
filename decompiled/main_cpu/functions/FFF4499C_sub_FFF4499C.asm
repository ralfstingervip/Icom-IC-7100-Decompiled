; ============================================================================
; Function: sub_FFF4499C
; Address:  0xFFF4499C - 0xFFF449B5 (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C6E5 (sub_FFF1C6B9) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
; ============================================================================

sub_FFF4499C:
  ; XREF IN: 0xFFF1C6E5(Code_Near_Call)
  FFF4499C  6040              sub     #4, sp
  FFF4499E  6605              mov.l   #0, r5
  FFF449A0  7351C1FB01        add     #1FBC1h, r5, r1
  FFF449A5  6604              mov.l   #0, r4
  FFF449A7  EF02              mov.l   sp, r2
  FFF449A9  4341              sub     r4, r1
  FFF449AB  6613              mov.l   #1, r3
  FFF449AD  05012CFD          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF449B1  5801              movu.b  4+var_4[sp], r1
  FFF449B3  6701              rtsd    #1
