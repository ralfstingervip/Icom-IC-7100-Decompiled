; ============================================================================
; Function: sub_FFF4C5E1
; Address:  0xFFF4C5E1 - 0xFFF4C5F2 (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF346B2 (sub_FFF3469E) [Code_Near_Call]
; ============================================================================

sub_FFF4C5E1:
  ; XREF IN: 0xFFF346B2(Code_Near_Call)
  FFF4C5E1  5B24              movu.b  r2, r4
  FFF4C5E3  FB22463A0000      mov.l   #byte_3A46, r2  ; XREF OUT: 0x00003A46:byte_3A46
  FFF4C5E9  6C34              shll    #3, r4
  FFF4C5EB  4B42              add     r4, r2
  FFF4C5ED  6683              mov.l   #8, r3
  FFF4C5EF  7F8F              smovf
  FFF4C5F1  02                rts
