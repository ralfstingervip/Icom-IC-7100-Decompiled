; ============================================================================
; Function: sub_FFF50960
; Address:  0xFFF50960 - 0xFFF5097B (size=27 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF506BA (sub_FFF506A8) [Code_Near_Call]
;   <- 0xFFF511A0 (sub_FFF51161) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Jump]
; ============================================================================

sub_FFF50960:
  ; XREF IN: 0xFFF506BA(Code_Near_Call), 0xFFF511A0(Code_Near_Call)
  FFF50960  6603              mov.l   #0, r3
  FFF50962  5B22              movu.b  r2, r2
  FFF50964  6C42              shll    #4, r2
  FFF50966  7335378601        add     #18637h, r3, r5
  FFF5096B  EF1F              mov.l   r1, r15
  FFF5096D  FF2152            add     r5, r2, r1
  FFF50970  4331              sub     r3, r1
  FFF50972  754310            mov.l   #10h, r3
  FFF50975  EFF2              mov.l   r15, r2
  FFF50977  04D66BFC          bra.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
