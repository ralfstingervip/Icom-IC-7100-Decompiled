; ============================================================================
; Function: sub_FFF3D468
; Address:  0xFFF3D468 - 0xFFF3D47B (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3D49A (sub_FFF3D47B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3D413 (sub_FFF3D413) [Code_Near_Jump]
; ============================================================================

sub_FFF3D468:
  ; XREF IN: 0xFFF3D49A(Code_Near_Call)
  FFF3D468  EF15              mov.l   r1, r5
  FFF3D46A  EF23              mov.l   r2, r3
  FFF3D46C  FB12B5360000      mov.l   #byte_36B5, r1  ; XREF OUT: 0x000036B5:byte_36B5
  FFF3D472  7544BF            mov.l   #-41h, r4
  FFF3D475  EF52              mov.l   r5, r2
  FFF3D477  5B33              movu.b  r3, r3
  FFF3D479  2E9A              bra.b   sub_FFF3D413  ; XREF OUT: 0xFFF3D413:sub_FFF3D413
