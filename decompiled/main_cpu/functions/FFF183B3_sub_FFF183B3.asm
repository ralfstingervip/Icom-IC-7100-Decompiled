; ============================================================================
; Function: sub_FFF183B3
; Address:  0xFFF183B3 - 0xFFF183BD (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF18378 (sub_FFF18362) [Code_Near_Call]
; ============================================================================

sub_FFF183B3:
  ; XREF IN: 0xFFF18378(Code_Near_Call)
  FFF183B3  5F14              movu.w  r1, r4
  FFF183B5  7554FF            cmp     #-1, r4
  FFF183B8  2A02              bgt.b   loc_FFF183BA  ; XREF OUT: 0xFFF183BA:loc_FFF183BA
loc_FFF183BA:
  ; XREF IN: 0xFFF183B8(Code_Near_Jump)
  FFF183BA  EF41              mov.l   r4, r1
  FFF183BC  02                rts
