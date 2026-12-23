; ============================================================================
; Function: sub_FFF0D0C4
; Address:  0xFFF0D0C4 - 0xFFF0D0C7 (size=3 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0D011 (sub_FFF0CFC1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0D32C (sub_FFF0D32C) [Code_Near_Jump]
; ============================================================================

sub_FFF0D0C4:
  ; XREF IN: 0xFFF0D011(Code_Near_Call)
  FFF0D0C4  386802            bra.w   sub_FFF0D32C  ; XREF OUT: 0xFFF0D32C:sub_FFF0D32C
