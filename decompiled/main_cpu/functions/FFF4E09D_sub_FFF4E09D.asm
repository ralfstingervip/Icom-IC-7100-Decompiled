; ============================================================================
; Function: sub_FFF4E09D
; Address:  0xFFF4E09D - 0xFFF4E0A5 (size=8 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4E203 (sub_FFF4E101) [Code_Near_Call]
; ============================================================================

sub_FFF4E09D:
  ; XREF IN: 0xFFF4E203(Code_Near_Call)
  FFF4E09D  711116            add     #16h, r1, r1
  FFF4E0A0  6673              mov.l   #7, r3
  FFF4E0A2  7F8F              smovf
  FFF4E0A4  02                rts
