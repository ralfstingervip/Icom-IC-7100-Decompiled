; ============================================================================
; Function: sub_FFF3F77E
; Address:  0xFFF3F77E - 0xFFF3F787 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3D29D (sub_FFF3D28B) [Code_Near_Call]
; ============================================================================

sub_FFF3F77E:
  ; XREF IN: 0xFFF3D29D(Code_Near_Call)
  FFF3F77E  FB424C080000      mov.l   #byte_84C, r4  ; XREF OUT: 0x0000084C:byte_84C
  FFF3F784  EC41              mov.l   [r4], r1
  FFF3F786  02                rts
