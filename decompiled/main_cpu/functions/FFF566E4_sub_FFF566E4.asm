; ============================================================================
; Function: sub_FFF566E4
; Address:  0xFFF566E4 - 0xFFF566ED (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF34338 (sub_FFF34336) [Code_Near_Call]
;   <- 0xFFF343B6 (sub_FFF343B0) [Code_Near_Call]
; ============================================================================

sub_FFF566E4:
  ; XREF IN: 0xFFF34338(Code_Near_Call), 0xFFF343B6(Code_Near_Call)
  FFF566E4  FB42C4420000      mov.l   #byte_42C4, r4  ; XREF OUT: 0x000042C4:byte_42C4
  FFF566EA  5841              movu.b  [r4], r1
  FFF566EC  02                rts
