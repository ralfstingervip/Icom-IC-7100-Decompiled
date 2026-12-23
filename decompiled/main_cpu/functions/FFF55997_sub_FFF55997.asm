; ============================================================================
; Function: sub_FFF55997
; Address:  0xFFF55997 - 0xFFF559A0 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B297 (sub_FFF3B27E) [Code_Near_Call]
; ============================================================================

sub_FFF55997:
  ; XREF IN: 0xFFF3B297(Code_Near_Call)
  FFF55997  FB421AF20000      mov.l   #byte_F21A, r4  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF5599D  B149              movu.b  5[r4], r1
  FFF5599F  02                rts
