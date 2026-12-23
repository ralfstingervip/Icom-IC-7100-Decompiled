; ============================================================================
; Function: sub_FFF183A9
; Address:  0xFFF183A9 - 0xFFF183B3 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1836D (sub_FFF18362) [Code_Near_Call]
; ============================================================================

sub_FFF183A9:
  ; XREF IN: 0xFFF1836D(Code_Near_Call)
  FFF183A9  5F14              movu.w  r1, r4
  FFF183AB  7554FF            cmp     #-1, r4
  FFF183AE  2A02              bgt.b   loc_FFF183B0  ; XREF OUT: 0xFFF183B0:loc_FFF183B0
loc_FFF183B0:
  ; XREF IN: 0xFFF183AE(Code_Near_Jump)
  FFF183B0  EF41              mov.l   r4, r1
  FFF183B2  02                rts
