; ============================================================================
; Function: sub_FFF3D0BA
; Address:  0xFFF3D0BA - 0xFFF3D0C2 (size=8 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0FCAB (sub_FFF0FC3C) [Code_Near_Call]
;   <- 0xFFF3CE09 (sub_FFF3CDEE) [Code_Near_Call]
; ============================================================================

sub_FFF3D0BA:
  ; XREF IN: 0xFFF0FCAB(Code_Near_Call), 0xFFF3CE09(Code_Near_Call)
  FFF3D0BA  FB5228D90000      mov.l   #byte_D928, r5  ; XREF OUT: 0x0000D928:byte_D928
  FFF3D0C0  5851              movu.b  [r5], r1
