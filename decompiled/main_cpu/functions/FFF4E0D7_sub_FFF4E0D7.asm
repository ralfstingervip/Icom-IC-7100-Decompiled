; ============================================================================
; Function: sub_FFF4E0D7
; Address:  0xFFF4E0D7 - 0xFFF4E0DF (size=8 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4E248 (sub_FFF4E101) [Code_Near_Call]
; ============================================================================

sub_FFF4E0D7:
  ; XREF IN: 0xFFF4E248(Code_Near_Call)
  FFF4E0D7  71111D            add     #1Dh, r1, r1
  FFF4E0DA  6673              mov.l   #7, r3
  FFF4E0DC  7F8F              smovf
  FFF4E0DE  02                rts
