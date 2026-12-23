; ============================================================================
; Function: sub_FFF445A6
; Address:  0xFFF445A6 - 0xFFF445AF (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF46362 (sub_FFF46310) [Code_Near_Call]
; ============================================================================

sub_FFF445A6:
  ; XREF IN: 0xFFF46362(Code_Near_Call)
  FFF445A6  FB4285DB0000      mov.l   #byte_DB85, r4  ; XREF OUT: 0x0000DB85:byte_DB85
  FFF445AC  5841              movu.b  [r4], r1
  FFF445AE  02                rts
