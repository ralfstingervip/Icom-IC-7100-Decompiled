; ============================================================================
; Function: sub_FFF4E064
; Address:  0xFFF4E064 - 0xFFF4E06B (size=7 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4E174 (sub_FFF4E101) [Code_Near_Call]
; ============================================================================

sub_FFF4E064:
  ; XREF IN: 0xFFF4E174(Code_Near_Call)
  FFF4E064  62F1              add     #0Fh, r1
  FFF4E066  6673              mov.l   #7, r3
  FFF4E068  7F8F              smovf
  FFF4E06A  02                rts
