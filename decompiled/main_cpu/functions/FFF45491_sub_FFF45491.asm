; ============================================================================
; Function: sub_FFF45491
; Address:  0xFFF45491 - 0xFFF4549A (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43F5A (sub_FFF43F71) [Code_Near_Call]
; ============================================================================

sub_FFF45491:
  ; XREF IN: 0xFFF43F5A(Code_Near_Call)
  FFF45491  FB42E2DB0000      mov.l   #byte_DBE2, r4  ; XREF OUT: 0x0000DBE2:byte_DBE2
  FFF45497  5841              movu.b  [r4], r1
  FFF45499  02                rts
