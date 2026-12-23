; ============================================================================
; Function: sub_FFF3DBF2
; Address:  0xFFF3DBF2 - 0xFFF3DBFB (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF08390 (sub_FFF08385) [Code_Near_Call]
;   <- 0xFFF083E2 (sub_FFF083D1) [Code_Near_Call]
; ============================================================================

sub_FFF3DBF2:
  ; XREF IN: 0xFFF08390(Code_Near_Call), 0xFFF083E2(Code_Near_Call)
  FFF3DBF2  FB423FD90000      mov.l   #byte_D93F, r4  ; XREF OUT: 0x0000D93F:byte_D93F
  FFF3DBF8  5841              movu.b  [r4], r1
  FFF3DBFA  02                rts
