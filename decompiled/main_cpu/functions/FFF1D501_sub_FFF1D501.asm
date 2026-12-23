; ============================================================================
; Function: sub_FFF1D501
; Address:  0xFFF1D501 - 0xFFF1D516 (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C739 (sub_FFF1C739) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Jump]
; Strings referenced (1):
;   0xFFF9B4B8: 'PartialVFO Rst'
; ============================================================================

sub_FFF1D501:
  ; XREF IN: 0xFFF1C739(Code_Near_Call)
  FFF1D501  6605              mov.l   #0, r5
  FFF1D503  7351F0FB01        add     #1FBF0h, r5, r1
  FFF1D508  FB22B8B4F9FF      mov.l   #aPartialvfoRst, r2; "PartialVFO Rst"  ; XREF OUT: 0xFFF9B4B8:aPartialvfoRst
  FFF1D50E  4351              sub     r5, r1
  FFF1D510  6673              mov.l   #7, r3
  FFF1D512  043BA0FF          bra.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
