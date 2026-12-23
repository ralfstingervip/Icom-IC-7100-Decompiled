; ============================================================================
; Function: sub_FFF1D516
; Address:  0xFFF1D516 - 0xFFF1D52B (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0D65A (sub_FFF0D598) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Jump]
; ============================================================================

sub_FFF1D516:
  ; XREF IN: 0xFFF0D65A(Code_Near_Call)
  FFF1D516  6605              mov.l   #0, r5
  FFF1D518  7351F0FB01        add     #1FBF0h, r5, r1
  FFF1D51D  FB22BFB4F9FF      mov.l   #(aPartialvfoRst+7), r2; "VFO Rst"  ; XREF OUT: 0xFFF9B4BF
  FFF1D523  4351              sub     r5, r1
  FFF1D525  6673              mov.l   #7, r3
  FFF1D527  0426A0FF          bra.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
